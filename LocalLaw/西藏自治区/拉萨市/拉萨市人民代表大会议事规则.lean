import Std

/- 《拉萨市人民代表大会议事规则》
拉萨市人民代表大会 · 索引公布日 2023-06-12，施行日 2023-06-12
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会议事规则»

/- 原文
第二条　市人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国共产党的领导、人民当家作主和依法治国有机统一，坚持和完善人民代表大会制度，坚持全过程人民民主，集体行使职权，履行宪法和法律赋予的职责，体现人民意志，维护人民利益，接受人民监督。
-/

/- 代表大会职权和原则。列举依宪依法履责、集体行使职权、全过程人民民主和人民监督等议事原则。 -/
def assemblyPrinciple (item : String) : Bool :=
  ["坚持指导思想", "坚持党的领导人民当家作主和依法治国有机统一", "坚持和完善人民代表大会制度", "坚持全过程人民民主", "集体行使职权", "履行宪法和法律赋予的职责", "体现人民意志", "维护人民利益", "接受人民监督"].contains item

theorem assemblyPrincipleRecognizes : assemblyPrinciple "集体行使职权" = true := by decide

example : assemblyPrinciple "集体行使职权" = true := by decide
example : assemblyPrinciple "由个人代行大会职权" = false := by decide

/- 原文
第十八条　主席团第一次会议的议程：
（一）推选主席团常务主席；
（二）推选代表大会各次全体会议的执行主席；
（三）决定副秘书长的人选；
（四）决定会议日程；
（五）决定表决议案的办法；
（六）决定代表提出议案的截止日期；
（七）其他需要由主席团第一次会议决定的事项。
-/

/- 主席团第一次会议议程。核对六项明确列举议程，并以其他事项须由第一次会议决定的条件容纳第七项。 -/
def firstPresidiumAgenda (item : String) (requiresFirstMeeting : Bool) : Bool :=
  ["推选主席团常务主席", "推选各次全体会议执行主席", "决定副秘书长人选",
    "决定会议日程", "决定表决议案办法", "决定代表提出议案截止日期"].contains item
    || requiresFirstMeeting

theorem standingChairOnAgenda : firstPresidiumAgenda "推选主席团常务主席" false = true := by decide

example : firstPresidiumAgenda "其他需决定事项" true = true := by decide
example : firstPresidiumAgenda "其他无需决定事项" false = false := by decide

/- 原文
第二十四条　市人民代表大会会议举行新闻发布会、记者会，根据需要设新闻发言人。
市人民代表大会会议通过广播、电视、报刊、网络等进行公开报道。
-/

/- 新闻发布和公开报道。会议举行新闻发布会和记者会，按需设发言人，并通过广播、电视、报刊、网络等公开报道。 -/
def listedReportingChannel (channel : String) : Bool :=
  ["广播", "电视", "报刊", "网络"].contains channel

def meetingPressEvent (event : String) : Bool :=
  ["新闻发布会", "记者会"].contains event

def spokespersonRequirement (needed appointed : Bool) : Bool :=
  !needed || appointed

theorem broadcastIsListed : listedReportingChannel "广播" = true := by decide

example : meetingPressEvent "记者会" = true := by decide
example : spokespersonRequirement true false = false := by decide

/- 原文
第五十一条　代表依法享有发言权和表决权。
代表在市人民代表大会各种会议上的发言和表决，不受法律追究。
-/

/- 代表发言表决权和免责。代表在市人民代表大会各种会议上的发言和表决不受法律追究。 -/
def assemblyActivityProtected (isRepresentative atAssemblyMeeting : Bool) (act : String) : Bool :=
  isRepresentative && atAssemblyMeeting && ["发言", "表决"].contains act

theorem assemblyActivityProtectedApplies : assemblyActivityProtected true true "表决" = true := by decide

example : assemblyActivityProtected true true "表决" = true := by decide
example : assemblyActivityProtected true false "发言" = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会议事规则»
