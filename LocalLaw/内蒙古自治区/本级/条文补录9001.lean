import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第十条（节选）　中小企业发展专项资金通过资助、购买服务、奖励等方式，重点用于支持中小企业专业化精细化特色化新颖化发展、公共服务体系和融资服务体系建设、产业转型升级以及信息化建设。
列明手段与对应事项核对
-/
def check_f5d37619ae8b_10 : Rule :=
  ⟨"中小企业发展专项资金通过", ["资助", "购买服务", "奖励"], "方式", "重点用于支持中小企业专业化精细化特色化新颖化发展、公共服务体系和融资服务体系建设、产业转型升级以及信息化建设"⟩
theorem rule_f5d37619ae8b_10 (e : Evidence) :
    review check_f5d37619ae8b_10 e = .listed ↔ matched check_f5d37619ae8b_10 e :=
  listed_iff check_f5d37619ae8b_10 e
example : tests check_f5d37619ae8b_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第三十二条（节选）　采取经济补助、环境优化、资源倾斜等措施，支持人口较少民族提高自我发展能力，
列明手段与对应事项核对
-/
def check_097263a8fa0a_32 : Rule :=
  ⟨"采取", ["经济补助", "环境优化", "资源倾斜"], "措施", "支持人口较少民族提高自我发展能力"⟩
theorem rule_097263a8fa0a_32 (e : Evidence) :
    review check_097263a8fa0a_32 e = .listed ↔ matched check_097263a8fa0a_32 e :=
  listed_iff check_097263a8fa0a_32 e
example : tests check_097263a8fa0a_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第十三条（节选）　引导有需要的老年人家庭开展居家适老化改造，对特殊困难老年人居家适老化改造通过财政补贴、社会捐赠等方式予以支持。
列明手段与对应事项核对
-/
def check_91f81fe3da07_13 : Rule :=
  ⟨"引导有需要的老年人家庭开展居家适老化改造，对特殊困难老年人居家适老化改造通过", ["财政补贴", "社会捐赠"], "方式", "予以支持"⟩
theorem rule_91f81fe3da07_13 (e : Evidence) :
    review check_91f81fe3da07_13 e = .listed ↔ matched check_91f81fe3da07_13 e :=
  listed_iff check_91f81fe3da07_13 e
example : tests check_91f81fe3da07_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9433ccb53223
原文节选
第五十九条（节选）　鼓励金融机构通过银行贷款、融资租赁、信托计划等方式，多渠道、多元化加大对养老机构以及相关企业的融资支持。
列明手段与对应事项核对
-/
def check_91f81fe3da07_59 : Rule :=
  ⟨"鼓励金融机构通过", ["银行贷款", "融资租赁", "信托计划"], "方式", "多渠道、多元化加大对养老机构以及相关企业的融资支持"⟩
theorem rule_91f81fe3da07_59 (e : Evidence) :
    review check_91f81fe3da07_59 e = .listed ↔ matched check_91f81fe3da07_59 e :=
  listed_iff check_91f81fe3da07_59 e
example : tests check_91f81fe3da07_59 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区出生缺陷防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928f1a664027ec
原文节选
第九条（节选）　自治区鼓励社会各界通过捐赠、公益赞助、提供志愿服务等方式支持和参与出生缺陷防治工作。
列明手段与对应事项核对
-/
def check_196bc935b676_9 : Rule :=
  ⟨"自治区鼓励社会各界通过", ["捐赠", "公益赞助", "提供志愿服务"], "方式", "支持和参与出生缺陷防治工作"⟩
theorem rule_196bc935b676_9 (e : Evidence) :
    review check_196bc935b676_9 e = .listed ↔ matched check_196bc935b676_9 e :=
  listed_iff check_196bc935b676_9 e
example : tests check_196bc935b676_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十四条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位，应当依法通过广播、电视、报刊、网络等媒体平台公布固体废物污染防治信息，
列明手段与对应事项核对
-/
def check_36263f3e8730_44 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位，应当依法通过", ["广播", "电视", "报刊", "网络"], "媒体", "平台公布固体废物污染防治信息"⟩
theorem rule_36263f3e8730_44 (e : Evidence) :
    review check_36263f3e8730_44 e = .listed ↔ matched check_36263f3e8730_44 e :=
  listed_iff check_36263f3e8730_44 e
example : tests check_36263f3e8730_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4c254fea065a
原文节选
第十条（节选）　可以聘请人大代表、政协委员、专家学者、社会人士等作为本级工会劳动法律监督委员会顾问，也可以通过聘请律师、购买服务等方式为工会劳动法律监督委员会提供法律服务。
可选手段及所属事项核对
-/
def check_2def0354ec73_10 : Rule :=
  ⟨"可以聘请人大代表、政协委员、专家学者、社会人士等作为本级工会劳动法律监督委员会顾问，也可以通过", ["聘请律师", "购买服务"], "方式", "为工会劳动法律监督委员会提供法律服务"⟩
theorem rule_2def0354ec73_10 (e : Evidence) :
    review check_2def0354ec73_10 e = .listed ↔ matched check_2def0354ec73_10 e :=
  listed_iff check_2def0354ec73_10 e
example : tests check_2def0354ec73_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第二十条（节选）　各级人民政府及其有关部门在项目推介对接、前期工作和报建审批事项办理、要素获取、政府投资支持等方面，通过优化流程、限时办结等方式，为民营经济组织投资提供规范高效便利的服务。
列明手段与对应事项核对
-/
def check_0905180b55ea_20 : Rule :=
  ⟨"各级人民政府及其有关部门在项目推介对接、前期工作和报建审批事项办理、要素获取、政府投资支持等方面，通过", ["优化流程", "限时办结"], "方式", "为民营经济组织投资提供规范高效便利的服务"⟩
theorem rule_0905180b55ea_20 (e : Evidence) :
    review check_0905180b55ea_20 e = .listed ↔ matched check_0905180b55ea_20 e :=
  listed_iff check_0905180b55ea_20 e
example : tests check_0905180b55ea_20 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
