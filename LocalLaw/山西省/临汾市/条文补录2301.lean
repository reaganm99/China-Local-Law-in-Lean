import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第四十三条（节选）　提名人、推荐候选人的主体应当书面向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
并列行为核对
-/
def check_b6a7b4277352_43 : Rule := ⟨"提名人、推荐候选人的主体", "书面向会议介绍候选人的基本情况", .none, "对代表提出的问题作必要的说明"⟩
theorem rule_b6a7b4277352_43 (e : Evidence) :
    review check_b6a7b4277352_43 e = .met ↔ fulfilled check_b6a7b4277352_43 e :=
  met_iff check_b6a7b4277352_43 e
example : tests check_b6a7b4277352_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第二十一条（节选）　市、县（市、区）住房和城乡建设主管部门应当因地制宜，编制农村自建房屋设计通用图册并予以公布，
并列行为核对
-/
def check_78ea5423b7fe_21 : Rule := ⟨"市、县（市、区）住房和城乡建设主管部门", "因地制宜，编制农村自建房屋设计通用图册", .none, "予以公布"⟩
theorem rule_78ea5423b7fe_21 (e : Evidence) :
    review check_78ea5423b7fe_21 e = .met ↔ fulfilled check_78ea5423b7fe_21 e :=
  met_iff check_78ea5423b7fe_21 e
example : tests check_78ea5423b7fe_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第二十四条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提出法规草案及其说明，并提供必要资料。
并列行为核对
-/
def check_832ca0ef4d41_24 : Rule := ⟨"向市人民代表大会及其常务委员会提出法规案，", "同时提出法规草案及其说明", .none, "提供必要资料"⟩
theorem rule_832ca0ef4d41_24 (e : Evidence) :
    review check_832ca0ef4d41_24 e = .met ↔ fulfilled check_832ca0ef4d41_24 e :=
  met_iff check_832ca0ef4d41_24 e
example : tests check_832ca0ef4d41_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十九条（节选）　纳入重污染天气应急减排清单的排污单位，应当根据市、县（市、区）人民政府制定的重污染天气应急预案和减排清单的任务，编制应急响应操作方案，并向所在地的市、县（市、区）人民政府生态环境主管部门备案。
并列行为核对
-/
def check_d442be7e0010_59 : Rule := ⟨"纳入重污染天气应急减排清单的排污单位，", "根据市、县（市、区）人民政府制定的重污染天气应急预案和减排清单的任务，编制应急响应操作方案", .none, "向所在地的市、县（市、区）人民政府生态环境主管部门备案"⟩
theorem rule_d442be7e0010_59 (e : Evidence) :
    review check_d442be7e0010_59 e = .met ↔ fulfilled check_d442be7e0010_59 e :=
  met_iff check_d442be7e0010_59 e
example : tests check_d442be7e0010_59 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十一条（节选）　文物建筑需要安装防雷装置时，应当结合实际和气象部门评估，经专家论证后安装，并定期检测、维修。
并列时效核对
-/
def check_ba257292c685_31 : Rule := ⟨"文物建筑需要安装防雷装置时，", "结合实际和气象部门评估，经专家论证后安装", .timing "定期", "检测、维修"⟩
theorem rule_ba257292c685_31 (e : Evidence) :
    review check_ba257292c685_31 e = .met ↔ fulfilled check_ba257292c685_31 e :=
  met_iff check_ba257292c685_31 e
example : tests check_ba257292c685_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《临汾市燃煤污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a123a0301c2951
原文节选
第二十六条（节选）　运输燃煤的车辆应当采取密闭措施，并按照市、县（市、区）人民政府规定的路线行驶，
并列行为核对
-/
def check_80641606b31d_26 : Rule := ⟨"运输燃煤的车辆", "采取密闭措施", .none, "按照市、县（市、区）人民政府规定的路线行驶"⟩
theorem rule_80641606b31d_26 (e : Evidence) :
    review check_80641606b31d_26 e = .met ↔ fulfilled check_80641606b31d_26 e :=
  met_iff check_80641606b31d_26 e
example : tests check_80641606b31d_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第十三条（节选）　电动自行车蓄电池销售者应当提供废旧电池更换、回收服务，并交由符合资质的单位统一处理。
并列行为核对
-/
def check_b2dfcd624314_13 : Rule := ⟨"电动自行车蓄电池销售者", "提供废旧电池更换、回收服务", .none, "交由符合资质的单位统一处理"⟩
theorem rule_b2dfcd624314_13 (e : Evidence) :
    review check_b2dfcd624314_13 e = .met ↔ fulfilled check_b2dfcd624314_13 e :=
  met_iff check_b2dfcd624314_13 e
example : tests check_b2dfcd624314_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当根据饮用水水源保护需要，有计划地对市区和县城集中式饮用水水源一级保护区内的单位和居民实施搬迁，并依法给予补偿。
并列依据核对
-/
def check_95c4083e6d74_24 : Rule := ⟨"市、县（市、区）人民政府", "根据饮用水水源保护需要，有计划地对市区和县城集中式饮用水水源一级保护区内的单位和居民实施搬迁", .legalBasis "依法", "给予补偿"⟩
theorem rule_95c4083e6d74_24 (e : Evidence) :
    review check_95c4083e6d74_24 e = .met ↔ fulfilled check_95c4083e6d74_24 e :=
  met_iff check_95c4083e6d74_24 e
example : tests check_95c4083e6d74_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
