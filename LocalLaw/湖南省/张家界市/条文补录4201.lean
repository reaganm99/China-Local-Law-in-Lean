import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第九条（节选）　符合下列情形之一的，农村村民可以以户为单位申请住房建设：（一）无自有农村住房的；（二）原有住房因灾毁损需要重建的；（三）具备分户条件，确需另立户修建住房的；（四）住房因国家建设项目征收或政策性搬迁的；（五）退出原有宅基地向农村村（组）集中建房点建房的；（六）因改善居住条件等原因需要拆旧建新的；（七）其他可以申请住房建设的情形。
列举情形择一核对
-/
def check_0116f0dbdeb8_9 : Rule := ⟨"符合", "下列情形之一的，农村村民可以以户为单位申请住房建设",
    "无自有农村住房的", "原有住房因灾毁损需要重建的", ["具备分户条件，确需另立户修建住房的", "住房因国家建设项目征收或政策性搬迁的", "退出原有宅基地向农村村（组）集中建房点建房的", "因改善居住条件等原因需要拆旧建新的", "其他可以申请住房建设的情形"], some "其他可以申请住房建设的情形"⟩
theorem rule_0116f0dbdeb8_9 (e : Evidence) :
    review check_0116f0dbdeb8_9 e = .triggered ↔ hit check_0116f0dbdeb8_9 e :=
  hit_iff check_0116f0dbdeb8_9 e
example : tests check_0116f0dbdeb8_9 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第十九条（节选）　违反本规定，有下列情形之一的，对主要责任人和直接责任人给予处分；构成犯罪的，依法追究刑事责任：（一）未依法处理违法占用永久基本农田等行为的；（二）未依法编制或者未按照法定程序编制、审批、修改村庄规划的；（三）未依法办理许可手续的；（四）对村民住房建设违法行为巡查不到位、制止查处不力的；（五）有其他玩忽职守、滥用职权、徇私舞弊等行为的。
列举情形择一核对
-/
def check_0116f0dbdeb8_19 : Rule := ⟨"违反本规定，有", "下列情形之一的，对主要责任人和直接责任人给予处分；构成犯罪的，依法追究刑事责任",
    "未依法处理违法占用永久基本农田等行为的", "未依法编制或者未按照法定程序编制、审批、修改村庄规划的", ["未依法办理许可手续的", "对村民住房建设违法行为巡查不到位、制止查处不力的", "有其他玩忽职守、滥用职权、徇私舞弊等行为的"], some "有其他玩忽职守、滥用职权、徇私舞弊等行为的"⟩
theorem rule_0116f0dbdeb8_19 (e : Evidence) :
    review check_0116f0dbdeb8_19 e = .triggered ↔ hit check_0116f0dbdeb8_19 e :=
  hit_iff check_0116f0dbdeb8_19 e
example : tests check_0116f0dbdeb8_19 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《张家界市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
原文节选
第二十九条（节选）　违反本条例，设置大型户外广告有下列行为之一的，由城市管理部门责令设置人限期改正或者自行拆除；逾期未改正的，按照广告设置面积每平方米一千元的标准处以罚款，罚款金额最高不超过十万元；逾期未自行拆除的，依法强制拆除：（一）未经许可擅自设置的；（二）存在较大安全隐患的。
列举行为择一核对
-/
def check_e14654e20914_29 : Rule := ⟨"违反本条例，设置大型户外广告有", "下列行为之一的，由城市管理部门责令设置人限期改正或者自行拆除；逾期未改正的，按照广告设置面积每平方米一千元的标准处以罚款，罚款金额最高不超过十万元；逾期未自行拆除的，依法强制拆除",
    "未经许可擅自设置的", "存在较大安全隐患的", [], none⟩
theorem rule_e14654e20914_29 (e : Evidence) :
    review check_e14654e20914_29 e = .triggered ↔ hit check_e14654e20914_29 e :=
  hit_iff check_e14654e20914_29 e
example : tests check_e14654e20914_29 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
