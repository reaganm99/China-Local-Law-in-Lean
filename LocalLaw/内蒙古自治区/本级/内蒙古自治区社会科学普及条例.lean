import Std

/- 《内蒙古自治区社会科学普及条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-07-23，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174dd1536681781
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区社会科学普及条例»

/- 原文
第十一条　社会科学普及的主要形式和载体：
（一）利用图书报刊、音视频、广播影视、互联网、新媒体和传统口头传承，以及公共场所宣传栏、橱窗、电子屏幕等宣传、传播媒介；
（二）使用国家通用语言文字或者少数民族语言文字编写、制作、出版社会科学普及图书、音像制品、电子出版物、应用软件；
（三）利用公共场所和历史人文资源等条件，建立社会科学普及基地；
（四）举办社会科学讲座、座谈会、展览、知识竞赛、社会服务咨询等活动；
（五）通过乌兰牧骑演出、那达慕大会等群众性文体形式，开展宣传普及活动；
（六）深入机关、社区、学校、农村牧区、企业、军营开展宣传普及活动；
（七）与社会科学普及活动相关的其他形式。
-/

/- 普及出版物的语言形式。聚焦第（二）项，核验所用语言是否具有条文列明的属性 -/
def listedPublicationForm (socialSciencePublication nationalLanguage minorityLanguage : Bool) : Prop :=
  socialSciencePublication = true ∧ (nationalLanguage = true ∨ minorityLanguage = true)

theorem minority_language_publication_is_listed (nationalLanguage : Bool) :
    listedPublicationForm true nationalLanguage true :=
  ⟨rfl, Or.inr rfl⟩

example : listedPublicationForm true true false := by unfold listedPublicationForm; decide
example : ¬ listedPublicationForm true false false := by unfold listedPublicationForm; decide

/- 原文
第十九条　商场、医院、广场、公园、机场、车站、旅游景区等公共场所经营或管理单位，应当利用相关设施宣传社会科学知识。
-/

/- 公共场所经营或管理单位。是公共场所且单位为经营方或管理方时，核验其是否利用相关设施宣传社会科学知识 -/
def venueOutreachCompliant (publicVenue operator manager usesFacilities : Bool) : Prop :=
  publicVenue = true → (operator = true ∨ manager = true) → usesFacilities = true

theorem public_venue_manager_must_use_facilities :
    ¬ venueOutreachCompliant true false true false := by unfold venueOutreachCompliant; decide

example : venueOutreachCompliant true true false true := by unfold venueOutreachCompliant; decide
example : ¬ venueOutreachCompliant true true false false := by unfold venueOutreachCompliant; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区社会科学普及条例»
