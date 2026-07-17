export interface Course {
  id: number
  title: string
  instructor: string
  school: string
  description: string
  category: string
  coverUrl?: string
  rating?: number
  price?: number
  originalPrice?: number
  isFree?: boolean
  discount?: number
  progress?: number
  status: 'upcoming' | 'ongoing' | 'completed'
  score?: number
  studentCount?: number
  teacherName?: string
}
export interface Filter {
  status: string[]
  categories: string[]
  type: string
  school?: string | undefined
}

export interface Chapter {
  id: number
  courseId: number
  title: string
  description: string
  sortOrder: number
  createdAt: string
  updatedAt: string
  lessons?: Lesson[]
  homeworks?: Homework[]
}

export interface Lesson {
  id: number
  chapterId: number
  title: string
  description: string
  videoUrl: string
  duration: number
  sortOrder: number
  isFree: boolean
  createdAt: string
  updatedAt: string
  completed?: boolean
  watchDuration?: number // 观看时长（秒）
  watchProgress?: number // 观看进度百分比
  isCompleted?: boolean // 是否完成观看
  lastPosition?: number // 最后观看位置（秒）
}

export interface Homework {
  id: number
  courseId: number
  chapterId: number
  title: string
  description: string
  deadline: string
  totalScore: number
  status: 'DONE' | 'NOT_DONE' | 'OVERDUE'
  createdAt: string
  updatedAt: string
  questions?: Question[]
}

export interface Question {
  id: number
  homeworkId: number
  type: 'SINGLE_CHOICE' | 'MULTIPLE_CHOICE' | 'CHOICE' | 'FILL_BLANK' | 'ESSAY'
  question: string
  options?: Record<string, string>
  answer: string[] | string
  correctAnswer: string
  score: number
  sortOrder: number
  createdAt: string
  userScore?: number
}

export interface Exam {
  id: number
  courseId: number
  title: string
  description: string
  startTime: string
  duration: number
  totalScore: number
  passingScore: number
  status: 'ACTIVE' | 'INACTIVE'
  createdAt: string
  updatedAt: string
  questions?: Question[]
}

export interface Submission {
  id: number
  examId?: number
  homeworkId?: number
  studentId: number
  answers: string
  score?: number
  feedback?: string
  startTime: string
  endTime?: string
  remainingTime: number
  status: 'IN_PROGRESS' | 'SUBMITTED' | 'GRADED'
  submittedAt?: string
  gradedAt?: string
  gradedBy?: number
  createdAt: string
  updatedAt: string
}

export interface Comment {
  id: number
  lessonId: number
  userId: number
  parentId?: number
  content: string
  isTop: boolean
  likeCount: number
  replyCount: number
  status: 'ACTIVE' | 'INACTIVE'
  createdAt: string
  updatedAt: string
  userNickname: string
  userAvatarUrl: string
  replies?: Comment[]
}

export interface User {
  id: number
  email: string
  password?: string
  nickname: string
  realName?: string
  avatarUrl?: string
  phone?: string
  gender?: 'MALE' | 'FEMALE'
  birthday?: string
  school?: string
  role: 'STUDENT' | 'TEACHER' | 'ADMIN'
  status: 'ACTIVE' | 'INACTIVE'
  createdAt: string
  updatedAt: string
}

export interface Notification {
  id: number
  userId: number
  type: string
  title: string
  courseId?: number
  content: string
  relatedId?: number
  isRead: boolean
  createdAt: string
  readAt?: string
}

export interface StudyProgress {
  id: number
  courseId: number
  studentId: number
  lessonId: number
  progress: number
  studyTime: number
  isCompleted: boolean
  lastPosition: number
  firstStudyAt: string
  lastStudyAt: string
}

// 观看记录接口
export interface WatchRecord {
  id?: number
  lessonId: number
  studentId: number
  watchDuration: number // 观看时长（秒）
  totalDuration: number // 课时总时长（秒）
  watchProgress: number // 观看进度百分比
  lastPosition: number // 最后观看位置（秒）
  isCompleted: boolean // 是否完成观看
  firstWatchAt?: string // 首次观看时间
  lastWatchAt?: string // 最后观看时间
  lessonTitle?: string // 课时标题
  chapterTitle?: string // 章节标题
  courseTitle?: string // 课程标题
}

// 更新观看记录请求接口
export interface UpdateWatchRecordRequest {
  lessonId: number
  studentId: number
  watchDuration: number
  lastPosition: number
}
