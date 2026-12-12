import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第六十一条（节选）　物业管理区域内委托物业服务人对共有部分、共有设施进行经营或者管理的，物业服务人可以依据物业服务合同或者管理规约的约定收取管理费用。
条件许可行为
-/
def check_d79d5dd38fd4_61 : Rule := ⟨.may, some "物业管理区域内委托物业服务人对共有部分、共有设施进行经营或者管理的", some "物业服务人", "依据物业服务合同或者管理规约的约定收取管理费用"⟩
theorem rule_d79d5dd38fd4_61 (x : Request) :
    basis check_d79d5dd38fd4_61 x = .allowed ↔ established check_d79d5dd38fd4_61 x :=
  basis_iff check_d79d5dd38fd4_61 x
example : tests check_d79d5dd38fd4_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十四条（节选）　村（居）民委员会、住宅小区业主委员会可以根据文明养犬公约划定犬只活动区域。
主体许可行为
-/
def check_f5c7de060190_24 : Rule := ⟨.may, none, some "村（居）民委员会、住宅小区业主委员会", "根据文明养犬公约划定犬只活动区域"⟩
theorem rule_f5c7de060190_24 (x : Request) :
    basis check_f5c7de060190_24 x = .allowed ↔ established check_f5c7de060190_24 x :=
  basis_iff check_f5c7de060190_24 x
example : tests check_f5c7de060190_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff6f8d23dce
原文节选
第四十四条（节选）　符合条件的医疗卫生机构可以通过变更登记事项或者经营范围开展养老服务。
主体许可行为
-/
def check_cb2e96c044b7_44 : Rule := ⟨.may, none, some "符合条件的医疗卫生机构", "通过变更登记事项或者经营范围开展养老服务"⟩
theorem rule_cb2e96c044b7_44 (x : Request) :
    basis check_cb2e96c044b7_44 x = .allowed ↔ established check_cb2e96c044b7_44 x :=
  basis_iff check_cb2e96c044b7_44 x
example : tests check_cb2e96c044b7_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
原文节选
第三十条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_2dca31dee04a_30 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_2dca31dee04a_30 (x : Request) :
    basis check_2dca31dee04a_30 x = .allowed ↔ established check_2dca31dee04a_30 x :=
  basis_iff check_2dca31dee04a_30 x
example : tests check_2dca31dee04a_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第三十九条（节选）　非国有历史建筑按照依法编制的维护修缮施工方案等要求进行维护修缮的，市、区人民政府可以给予维护修缮费用百分之十以上百分之四十以下的补贴。
条件许可行为
-/
def check_998ca2410280_39 : Rule := ⟨.may, some "非国有历史建筑按照依法编制的维护修缮施工方案等要求进行维护修缮的", some "市、区人民政府", "给予维护修缮费用百分之十以上百分之四十以下的补贴"⟩
theorem rule_998ca2410280_39 (x : Request) :
    basis check_998ca2410280_39 x = .allowed ↔ established check_998ca2410280_39 x :=
  basis_iff check_998ca2410280_39 x
example : tests check_998ca2410280_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb1139333957
原文节选
第四十六条（节选）　对因保护历史建筑而确需调整详细规划的，可以给予利害关系人开发权益奖励。
条件许可行为
-/
def check_998ca2410280_46 : Rule := ⟨.may, some "对因保护历史建筑而确需调整详细规划的", none, "给予利害关系人开发权益奖励"⟩
theorem rule_998ca2410280_46 (x : Request) :
    basis check_998ca2410280_46 x = .allowed ↔ established check_998ca2410280_46 x :=
  basis_iff check_998ca2410280_46 x
example : tests check_998ca2410280_46 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2104d8caa344b
原文节选
第六条（节选）　任何单位和个人有权对排水违法行为进行举报。
主体权利行使
-/
def check_a285240b510d_6 : Rule := ⟨.right, none, some "任何单位和个人", "对排水违法行为进行举报"⟩
theorem rule_a285240b510d_6 (x : Request) :
    basis check_a285240b510d_6 x = .entitled ↔ established check_a285240b510d_6 x :=
  basis_iff check_a285240b510d_6 x
example : tests check_a285240b510d_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第十七条（节选）　对属于最低生活保障家庭或者最低生活保障边缘家庭的白内障患者实施复明手术的，区人民政府可以给予财政补贴。
条件许可行为
-/
def check_ad368ed28607_17 : Rule := ⟨.may, some "对属于最低生活保障家庭或者最低生活保障边缘家庭的白内障患者实施复明手术的", some "区人民政府", "给予财政补贴"⟩
theorem rule_ad368ed28607_17 (x : Request) :
    basis check_ad368ed28607_17 x = .allowed ↔ established check_ad368ed28607_17 x :=
  basis_iff check_ad368ed28607_17 x
example : tests check_ad368ed28607_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd74882242b5c
原文节选
第三十二条（节选）　最低生活保障家庭或者最低生活保障边缘家庭的残疾人申办《中华人民共和国残疾人证》的，区人民政府可以对残疾评定费用给予财政补贴。
条件许可行为
-/
def check_ad368ed28607_32 : Rule := ⟨.may, some "最低生活保障家庭或者最低生活保障边缘家庭的残疾人申办《中华人民共和国残疾人证》的", some "区人民政府", "对残疾评定费用给予财政补贴"⟩
theorem rule_ad368ed28607_32 (x : Request) :
    basis check_ad368ed28607_32 x = .allowed ↔ established check_ad368ed28607_32 x :=
  basis_iff check_ad368ed28607_32 x
example : tests check_ad368ed28607_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《佛山市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740f24a72b5915
原文节选
第二十四条（节选）　当事人拒不履行处罚决定的，可以依法向有管辖权的人民法院申请强制执行。
条件许可行为
-/
def check_55ea5c3b1fac_24 : Rule := ⟨.may, some "当事人拒不履行处罚决定的", none, "依法向有管辖权的人民法院申请强制执行"⟩
theorem rule_55ea5c3b1fac_24 (x : Request) :
    basis check_55ea5c3b1fac_24 x = .allowed ↔ established check_55ea5c3b1fac_24 x :=
  basis_iff check_55ea5c3b1fac_24 x
example : tests check_55ea5c3b1fac_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
