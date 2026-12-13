import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第十四条（节选）　交通运输、商务、城市管理综合执法、文化和旅游等部门应当在机场、车站、码头、商场、广场、公园、景区、展览馆、游乐场等公共场所，采取发放宣传资料、播放视频音频等方式，宣传、倡导文明出行、文明旅游。
列明手段与对应事项核对
-/
def check_0630051f09c8_14 : Rule :=
  ⟨"交通运输、商务、城市管理综合执法、文化和旅游等部门应当在机场、车站、码头、商场、广场、公园、景区、展览馆、游乐场等公共场所，采取", ["发放宣传资料", "播放视频音频"], "方式", "宣传、倡导文明出行、文明旅游"⟩
theorem rule_0630051f09c8_14 (e : Evidence) :
    review check_0630051f09c8_14 e = .listed ↔ matched check_0630051f09c8_14 e :=
  listed_iff check_0630051f09c8_14 e
example : tests check_0630051f09c8_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十三条（节选）　非公共信用信息，是指信用服务机构、行业协会、商会及其他企事业单位和社会组织（统称非公共信用信息提供主体）在提供服务、生产经营活动或者行业自律管理等活动中产生或者获取的社会信用信息，以及信用主体以声明、自愿注册、自主申报、社会承诺等形式提供的自身社会信用信息。
列明手段与对应事项核对
-/
def check_a34b40b41280_33 : Rule :=
  ⟨"非公共信用信息，是指信用服务机构、行业协会、商会及其他企事业单位和社会组织（统称非公共信用信息提供主体）在提供服务、生产经营活动或者行业自律管理等活动中产生或者获取的社会信用信息，以及信用主体以", ["声明", "自愿注册", "自主申报", "社会承诺"], "形式", "提供的自身社会信用信息"⟩
theorem rule_a34b40b41280_33 (e : Evidence) :
    review check_a34b40b41280_33 e = .listed ↔ matched check_a34b40b41280_33 e :=
  listed_iff check_a34b40b41280_33 e
example : tests check_a34b40b41280_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第十一条（节选）　共产主义青年团、妇女联合会、残疾人联合会、关心下一代工作委员会以及其他有关人民团体、社会组织，应当通过搭建公益平台、组建志愿服务队伍、培养社会工作者等方式，组织引导社会力量对未成年人开展法治宣传教育、关爱保护、安置帮教等活动。
办理要求中的列举方式核对
-/
def check_81ba530044de_11 : Rule :=
  ⟨"共产主义青年团、妇女联合会、残疾人联合会、关心下一代工作委员会以及其他有关人民团体、社会组织，应当通过", ["搭建公益平台", "组建志愿服务队伍", "培养社会工作者"], "方式", "组织引导社会力量对未成年人开展法治宣传教育、关爱保护、安置帮教等活动"⟩
theorem rule_81ba530044de_11 (e : Evidence) :
    review check_81ba530044de_11 e = .listed ↔ matched check_81ba530044de_11 e :=
  listed_iff check_81ba530044de_11 e
example : tests check_81ba530044de_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
