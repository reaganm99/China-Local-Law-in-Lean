import LocalLaw.PublicActors

/- 仅处理逐一适用于并列主体的规范。先结合本法规的定义核实适用范围、完整行为、限定及例外。
核对同一当事人是否具有列明身份之一。未知不能代替明确排除。权利行使情况与义务履行情况分开判断。
此处只判断所列行为，不能直接认定违法责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PublicActors

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第六条（节选）　任何单位和个人有权对违反产品质量法律、法规的行为，向产品质量监督管理部门或者其他有关部门检举。
并列主体的权利行使
-/
def check_1b117e7da3da_6 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "对违反产品质量法律、法规的行为，向产品质量监督管理部门或者其他有关部门检举"⟩
theorem rule_1b117e7da3da_6 (e : Evidence) :
    assess check_1b117e7da3da_6 e = judge check_1b117e7da3da_6.mode .yes ↔ e.applied check_1b117e7da3da_6.context = .yes ∧
      (∃ c ∈ check_1b117e7da3da_6.categories, e.identity c = .yes) ∧ e.observed check_1b117e7da3da_6.action = .yes :=
  observed_iff check_1b117e7da3da_6 e
example : tests check_1b117e7da3da_6 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第三十三条（节选）　任何单位和个人都有权举报、投诉价格违法行为。
并列主体的权利行使
-/
def check_3496d91579d0_33 : Rule :=
  ⟨"任何单位和个人都", [.unit, .individual], .right, "举报、投诉价格违法行为"⟩
theorem rule_3496d91579d0_33 (e : Evidence) :
    assess check_3496d91579d0_33 e = judge check_3496d91579d0_33.mode .yes ↔ e.applied check_3496d91579d0_33.context = .yes ∧
      (∃ c ∈ check_3496d91579d0_33.categories, e.identity c = .yes) ∧ e.observed check_3496d91579d0_33.action = .yes :=
  observed_iff check_3496d91579d0_33 e
example : tests check_3496d91579d0_33 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c55be09979d5
原文节选
第四条（节选）　对损害消费者合法权益的行为，一切组织和个人有权进行监督。
并列主体的权利行使
-/
def check_3bcca7453f14_4 : Rule :=
  ⟨"对损害消费者合法权益的行为，一切组织和个人", [.organization, .individual], .right, "进行监督"⟩
theorem rule_3bcca7453f14_4 (e : Evidence) :
    assess check_3bcca7453f14_4 e = judge check_3bcca7453f14_4.mode .yes ↔ e.applied check_3bcca7453f14_4.context = .yes ∧
      (∃ c ∈ check_3bcca7453f14_4.categories, e.identity c = .yes) ∧ e.observed check_3bcca7453f14_4.action = .yes :=
  observed_iff check_3bcca7453f14_4 e
example : tests check_3bcca7453f14_4 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab9ccf541ae0
原文节选
第三十条（节选）　任何单位和个人不得侵占农业机械化管理机构和服务机构的房屋、场地、设施、设备、机具等资产。
并列主体的禁止行为
-/
def check_7e82613b92be_30 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .ban, "侵占农业机械化管理机构和服务机构的房屋、场地、设施、设备、机具等资产"⟩
theorem rule_7e82613b92be_30 (e : Evidence) :
    assess check_7e82613b92be_30 e = judge check_7e82613b92be_30.mode .yes ↔ e.applied check_7e82613b92be_30.context = .yes ∧
      (∃ c ∈ check_7e82613b92be_30.categories, e.identity c = .yes) ∧ e.observed check_7e82613b92be_30.action = .yes :=
  observed_iff check_7e82613b92be_30 e
example : tests check_7e82613b92be_30 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3523799a
原文节选
第六条（节选）　任何单位和个人有权检举、揭发、控告不正当竞争行为。
并列主体的权利行使
-/
def check_3d6bc906a97c_6 : Rule :=
  ⟨"任何单位和个人", [.unit, .individual], .right, "检举、揭发、控告不正当竞争行为"⟩
theorem rule_3d6bc906a97c_6 (e : Evidence) :
    assess check_3d6bc906a97c_6 e = judge check_3d6bc906a97c_6.mode .yes ↔ e.applied check_3d6bc906a97c_6.context = .yes ∧
      (∃ c ∈ check_3d6bc906a97c_6.categories, e.identity c = .yes) ∧ e.observed check_3d6bc906a97c_6.action = .yes :=
  observed_iff check_3d6bc906a97c_6 e
example : tests check_3d6bc906a97c_6 =
    [.exercised, .exercised, .exercised, .otherCase, .unknown, .otherCase, .unknown, .notExercised, .unknown] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce4f040e47
原文节选
第十五条（节选）　从事科研、生产、经营活动的单位和个人必须执行强制性标准。
并列主体的行为义务
-/
def check_f50ca03f939c_15 : Rule :=
  ⟨"从事科研、生产、经营活动的单位和个人", [.unit, .individual], .duty, "执行强制性标准"⟩
theorem rule_f50ca03f939c_15 (e : Evidence) :
    assess check_f50ca03f939c_15 e = judge check_f50ca03f939c_15.mode .yes ↔ e.applied check_f50ca03f939c_15.context = .yes ∧
      (∃ c ∈ check_f50ca03f939c_15.categories, e.identity c = .yes) ∧ e.observed check_f50ca03f939c_15.action = .yes :=
  observed_iff check_f50ca03f939c_15 e
example : tests check_f50ca03f939c_15 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十一条（节选）　从事车辆清洗、修理的单位和个人，不得向道路排泄污水或者堆放垃圾。
并列主体的禁止行为
-/
def check_788d88d6087e_31 : Rule :=
  ⟨"从事车辆清洗、修理的单位和个人，", [.unit, .individual], .ban, "向道路排泄污水或者堆放垃圾"⟩
theorem rule_788d88d6087e_31 (e : Evidence) :
    assess check_788d88d6087e_31 e = judge check_788d88d6087e_31.mode .yes ↔ e.applied check_788d88d6087e_31.context = .yes ∧
      (∃ c ∈ check_788d88d6087e_31.categories, e.identity c = .yes) ∧ e.observed check_788d88d6087e_31.action = .yes :=
  observed_iff check_788d88d6087e_31 e
example : tests check_788d88d6087e_31 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区收费公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4f3cf05c7
原文节选
第二十八条（节选）　未经批准，任何单位和个人不得在控制区内擅自设置户外广告牌。
并列主体的禁止行为
-/
def check_7c328f5835db_28 : Rule :=
  ⟨"未经批准，任何单位和个人", [.unit, .individual], .ban, "在控制区内擅自设置户外广告牌"⟩
theorem rule_7c328f5835db_28 (e : Evidence) :
    assess check_7c328f5835db_28 e = judge check_7c328f5835db_28.mode .yes ↔ e.applied check_7c328f5835db_28.context = .yes ∧
      (∃ c ∈ check_7c328f5835db_28.categories, e.identity c = .yes) ∧ e.observed check_7c328f5835db_28.action = .yes :=
  observed_iff check_7c328f5835db_28 e
example : tests check_7c328f5835db_28 =
    [.prohibited, .prohibited, .prohibited, .otherCase, .unknown, .otherCase, .unknown, .notObserved, .unknown] := by rfl

/- 《宁夏回族自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd6e2d1b019c6
原文节选
第五条（节选）　对在测绘工作、测绘科学技术研究等方面做出显著成绩的单位和个人，应当给予表彰和奖励。
并列主体的行为义务
-/
def check_2ddb56b6a1aa_5 : Rule :=
  ⟨"对在测绘工作、测绘科学技术研究等方面做出显著成绩的单位和个人，", [.unit, .individual], .duty, "给予表彰和奖励"⟩
theorem rule_2ddb56b6a1aa_5 (e : Evidence) :
    assess check_2ddb56b6a1aa_5 e = judge check_2ddb56b6a1aa_5.mode .yes ↔ e.applied check_2ddb56b6a1aa_5.context = .yes ∧
      (∃ c ∈ check_2ddb56b6a1aa_5.categories, e.identity c = .yes) ∧ e.observed check_2ddb56b6a1aa_5.action = .yes :=
  observed_iff check_2ddb56b6a1aa_5 e
example : tests check_2ddb56b6a1aa_5 =
    [.complied, .complied, .complied, .otherCase, .unknown, .otherCase, .unknown, .missing, .unknown] := by rfl

end LocalLaw.Supplement
