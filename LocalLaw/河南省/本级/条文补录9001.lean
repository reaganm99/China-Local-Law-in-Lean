import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第二十七条（节选）　各级人民政府鼓励农村土地承包经营权流转，采用公司加农户等经营方式，发挥农民专业合作社、家庭农场、涉农企业等多种经营主体作用，健全农业专业化社会化服务体系，支持通过订单农业、入股分红、托管服务等方式，将小农户融入农业产业链，
列明手段与对应事项核对
-/
def check_5f8b6588fa94_27 : Rule :=
  ⟨"各级人民政府鼓励农村土地承包经营权流转，采用公司加农户等经营方式，发挥农民专业合作社、家庭农场、涉农企业等多种经营主体作用，健全农业专业化社会化服务体系，支持通过", ["订单农业", "入股分红", "托管服务"], "方式", "将小农户融入农业产业链"⟩
theorem rule_5f8b6588fa94_27 (e : Evidence) :
    review check_5f8b6588fa94_27 e = .listed ↔ matched check_5f8b6588fa94_27 e :=
  listed_iff check_5f8b6588fa94_27 e
example : tests check_5f8b6588fa94_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第九条（节选）　通过整合、脱钩、转企、转型等方式，推进职责任务相近的事业单位跨部门整合，
列明手段与对应事项核对
-/
def check_c5bf98457382_9 : Rule :=
  ⟨"通过", ["整合", "脱钩", "转企", "转型"], "方式", "推进职责任务相近的事业单位跨部门整合"⟩
theorem rule_c5bf98457382_9 (e : Evidence) :
    review check_c5bf98457382_9 e = .listed ↔ matched check_c5bf98457382_9 e :=
  listed_iff check_c5bf98457382_9 e
example : tests check_c5bf98457382_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第二十五条（节选）　劳动行政部门应将集体合同的履行情况作为劳动监察的重要内容，通过日常巡视监察、举报专查和专项检查等形式进行监督检查。
列明手段与对应事项核对
-/
def check_7badb2e6bccf_25 : Rule :=
  ⟨"劳动行政部门应将集体合同的履行情况作为劳动监察的重要内容，通过", ["日常巡视监察", "举报专查和专项检查"], "形式", "进行监督检查"⟩
theorem rule_7badb2e6bccf_25 (e : Evidence) :
    review check_7badb2e6bccf_25 e = .listed ↔ matched check_7badb2e6bccf_25 e :=
  listed_iff check_7badb2e6bccf_25 e
example : tests check_7badb2e6bccf_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第五十八条（节选）　对堆放量较大、比较集中的建筑垃圾可以通过堆山造景、建设公园等方式，进行综合利用和生态修复。
可选手段及所属事项核对
-/
def check_044d9136fc0b_58 : Rule :=
  ⟨"对堆放量较大、比较集中的建筑垃圾可以通过", ["堆山造景", "建设公园"], "方式", "进行综合利用和生态修复"⟩
theorem rule_044d9136fc0b_58 (e : Evidence) :
    review check_044d9136fc0b_58 e = .listed ↔ matched check_044d9136fc0b_58 e :=
  listed_iff check_044d9136fc0b_58 e
example : tests check_044d9136fc0b_58 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第六十一条（节选）　鼓励金融机构通过绿色信贷、绿色债券、绿色基金、绿色信托、绿色保险等方式，加大对固体废物污染环境防治项目的金融支持力度。
列明手段与对应事项核对
-/
def check_044d9136fc0b_61 : Rule :=
  ⟨"鼓励金融机构通过", ["绿色信贷", "绿色债券", "绿色基金", "绿色信托", "绿色保险"], "方式", "加大对固体废物污染环境防治项目的金融支持力度"⟩
theorem rule_044d9136fc0b_61 (e : Evidence) :
    review check_044d9136fc0b_61 e = .listed ↔ matched check_044d9136fc0b_61 e :=
  listed_iff check_044d9136fc0b_61 e
example : tests check_044d9136fc0b_61 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第十条（节选）　对不适宜下放的权限，应当通过延伸服务窗口、开通网络直报端口、建立领办代办服务制度等方式，为开发区企业提供便利。
办理要求中的列举方式核对
-/
def check_1674a4dea68b_10 : Rule :=
  ⟨"对不适宜下放的权限，应当通过", ["延伸服务窗口", "开通网络直报端口", "建立领办代办服务制度"], "方式", "为开发区企业提供便利"⟩
theorem rule_1674a4dea68b_10 (e : Evidence) :
    review check_1674a4dea68b_10 e = .listed ↔ matched check_1674a4dea68b_10 e :=
  listed_iff check_1674a4dea68b_10 e
example : tests check_1674a4dea68b_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《河南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec1dac2bd2
原文节选
第二十二条（节选）　社会科学普及基地应当发挥示范和辐射作用，通过展览、讲座、咨询等形式，普及社会科学知识。
列明手段与对应事项核对
-/
def check_6dc7fcfb8e83_22 : Rule :=
  ⟨"社会科学普及基地应当发挥示范和辐射作用，通过", ["展览", "讲座", "咨询"], "形式", "普及社会科学知识"⟩
theorem rule_6dc7fcfb8e83_22 (e : Evidence) :
    review check_6dc7fcfb8e83_22 e = .listed ↔ matched check_6dc7fcfb8e83_22 e :=
  listed_iff check_6dc7fcfb8e83_22 e
example : tests check_6dc7fcfb8e83_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
