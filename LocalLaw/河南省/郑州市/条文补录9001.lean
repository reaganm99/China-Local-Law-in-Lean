import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第九条（节选）　全国家庭教育宣传周期间，国家机关、企业事业单位、人民团体、社会组织、村（居）民委员会等单位，可以通过公益宣传、广场活动、讲座、论坛、经验分享会等形式，开展家庭教育宣传及公益性指导服务活动。
可选手段及所属事项核对
-/
def check_b447e5185fd3_9 : Rule :=
  ⟨"全国家庭教育宣传周期间，国家机关、企业事业单位、人民团体、社会组织、村（居）民委员会等单位，可以通过", ["公益宣传", "广场活动", "讲座", "论坛", "经验分享会"], "形式", "开展家庭教育宣传及公益性指导服务活动"⟩
theorem rule_b447e5185fd3_9 (e : Evidence) :
    review check_b447e5185fd3_9 e = .listed ↔ matched check_b447e5185fd3_9 e :=
  listed_iff check_b447e5185fd3_9 e
example : tests check_b447e5185fd3_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十四条（节选）　市、县（市）、区教育部门、妇女联合会通过开设网络家长学校、开通家庭教育网络指导服务平台、研发家庭教育指导服务新媒体产品、制播家庭教育网络课程等形式，免费提供家庭教育网络公共服务，
列明手段与对应事项核对
-/
def check_b447e5185fd3_14 : Rule :=
  ⟨"市、县（市）、区教育部门、妇女联合会通过", ["开设网络家长学校", "开通家庭教育网络指导服务平台", "研发家庭教育指导服务新媒体产品", "制播家庭教育网络课程"], "形式", "免费提供家庭教育网络公共服务"⟩
theorem rule_b447e5185fd3_14 (e : Evidence) :
    review check_b447e5185fd3_14 e = .listed ↔ matched check_b447e5185fd3_14 e :=
  listed_iff check_b447e5185fd3_14 e
example : tests check_b447e5185fd3_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第十五条（节选）　中小学校、幼儿园可以通过家长学校、家长会、家访、家长开放日、家长接待日、校报校刊、学校网站、即时通讯工具等方式和途径，定期组织家庭教育信息交流，
可选手段及所属事项核对
-/
def check_b447e5185fd3_15 : Rule :=
  ⟨"中小学校、幼儿园可以通过", ["家长学校", "家长会", "家访", "家长开放日", "家长接待日", "校报校刊", "学校网站", "即时通讯工具"], "方式和途径", "定期组织家庭教育信息交流"⟩
theorem rule_b447e5185fd3_15 (e : Evidence) :
    review check_b447e5185fd3_15 e = .listed ↔ matched check_b447e5185fd3_15 e :=
  listed_iff check_b447e5185fd3_15 e
example : tests check_b447e5185fd3_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第二十八条（节选）　耕地、草地、林地、水土保持设施因采矿受到破坏的，采矿单位或个人应因地制宜地采取回填复垦、植树种草等措施予以恢复。
列明手段与对应事项核对
-/
def check_6360480652f7_28 : Rule :=
  ⟨"耕地、草地、林地、水土保持设施因采矿受到破坏的，采矿单位或个人应因地制宜地采取", ["回填复垦", "植树种草"], "措施", "予以恢复"⟩
theorem rule_6360480652f7_28 (e : Evidence) :
    review check_6360480652f7_28 e = .listed ↔ matched check_6360480652f7_28 e :=
  listed_iff check_6360480652f7_28 e
example : tests check_6360480652f7_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第三十八条（节选）　市、县（市）、区人民代表大会常务委员会通过听取专项工作报告、开展执法检查、组织代表视察调研等方式，加强对网格化服务管理工作的监督，
列明手段与对应事项核对
-/
def check_a143e5bd4fff_38 : Rule :=
  ⟨"市、县（市）、区人民代表大会常务委员会通过", ["听取专项工作报告", "开展执法检查", "组织代表视察调研"], "方式", "加强对网格化服务管理工作的监督"⟩
theorem rule_a143e5bd4fff_38 (e : Evidence) :
    review check_a143e5bd4fff_38 e = .listed ↔ matched check_a143e5bd4fff_38 e :=
  listed_iff check_a143e5bd4fff_38 e
example : tests check_a143e5bd4fff_38 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement
