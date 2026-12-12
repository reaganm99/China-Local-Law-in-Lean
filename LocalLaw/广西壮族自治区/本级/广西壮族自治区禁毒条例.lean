import Std

/- 《广西壮族自治区禁毒条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区禁毒条例»

/- 原文
第十九条　报社、杂志社、广播电台、电视台及电影院、互联网站、移动通信等单位，应当根据禁毒工作需要，免费刊登、播放禁毒公益广告和禁毒节目等，开展公益性禁毒宣传教育。
图书馆、博物馆、科技馆、剧院、文化宫、少年宫、会展中心、体育馆等公共文化服务场所应当设置禁毒宣传设施，提供禁毒宣传教育读物。
-/

/- 公共文化服务场所的公益宣传义务。公共文化服务场所须同时设置禁毒宣传设施并提供禁毒宣传教育读物。 -/
def publicCultureVenueDuties (hasFacilities hasReadingMaterials : Bool) : Bool :=
  hasFacilities && hasReadingMaterials

theorem publicCultureVenueNeedsReadingMaterials (hasReadingMaterials : Bool)
    (h : publicCultureVenueDuties true hasReadingMaterials = true) :
    hasReadingMaterials = true := by
  simpa [publicCultureVenueDuties] using h

example : publicCultureVenueDuties true true = true := by decide
example : publicCultureVenueDuties true false = false := by decide

/- 原文
第二十条　教育行政部门应当将禁毒知识纳入教育、教学内容，开展师资培训，指导和督促学校落实毒品预防教学任务。
学校应当开展毒品预防专题教育，落实禁毒知识教学计划、师资和课时，在日常教学等活动中加强禁毒主题教育；学校图书馆、阅览室应当配备禁毒知识读物；校园应当设立禁毒宣传教育基地（园地）或者禁毒宣传专栏。
未成年人的父母或者其他监护人应当对未成年人进行毒品危害的教育，防止其吸食、注射毒品或者进行其他毒品违法犯罪活动。
-/

/- 校园禁毒宣传设施及图书馆、阅览室读物。校园须设禁毒宣传教育基地（园地）或宣传专栏，学校图书馆、阅览室须配备读物。 -/
def schoolPublicityResources (libraryMaterials readingRoomMaterials educationSite publicityColumn : Bool) : Prop :=
  libraryMaterials = true ∧ readingRoomMaterials = true ∧
    (educationSite = true ∨ publicityColumn = true)

theorem schoolNeedsPublicityColumnWithoutEducationSite (libraryMaterials readingRoomMaterials publicityColumn : Bool)
    (h : schoolPublicityResources libraryMaterials readingRoomMaterials false publicityColumn) :
    publicityColumn = true := by
  simpa using h.2.2

example : schoolPublicityResources true true false true := by simp [schoolPublicityResources]
example : ¬ schoolPublicityResources true true false false := by simp [schoolPublicityResources]

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区禁毒条例»
