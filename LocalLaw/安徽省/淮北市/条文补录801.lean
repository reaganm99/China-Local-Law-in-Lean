import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第四条（节选）　市城镇排水主管部门负责全市排水监督管理工作；
直接负责事项
-/
def check_2a9b5e9f7e0f_4 : Rule := ⟨.direct, "市城镇排水主管部门", "全市排水监督管理工作"⟩
theorem rule_2a9b5e9f7e0f_4 (x : Record) :
    assess check_2a9b5e9f7e0f_4 x = .missing ↔
      x.inScope check_2a9b5e9f7e0f_4.office check_2a9b5e9f7e0f_4.matter = .yes ∧
      allocation check_2a9b5e9f7e0f_4 x = .yes ∧ x.performed check_2a9b5e9f7e0f_4.office check_2a9b5e9f7e0f_4.matter = .no :=
  missing_iff _ _
example : tests check_2a9b5e9f7e0f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第四条（节选）　市住房和城乡建设行政主管部门负责全市建筑装饰装修行业的监督管理工作。
直接负责事项
-/
def check_0ce9a52758d8_4 : Rule := ⟨.direct, "市住房和城乡建设行政主管部门", "全市建筑装饰装修行业的监督管理工作"⟩
theorem rule_0ce9a52758d8_4 (x : Record) :
    assess check_0ce9a52758d8_4 x = .missing ↔
      x.inScope check_0ce9a52758d8_4.office check_0ce9a52758d8_4.matter = .yes ∧
      allocation check_0ce9a52758d8_4 x = .yes ∧ x.performed check_0ce9a52758d8_4.office check_0ce9a52758d8_4.matter = .no :=
  missing_iff _ _
example : tests check_0ce9a52758d8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第五条（节选）　县(区)城市管理部门负责本行政区域内户外广告和牌匾标识管理工作。
直接负责事项
-/
def check_5ccb4ed885ae_5 : Rule := ⟨.direct, "县(区)城市管理部门", "本行政区域内户外广告和牌匾标识管理工作"⟩
theorem rule_5ccb4ed885ae_5 (x : Record) :
    assess check_5ccb4ed885ae_5 x = .missing ↔
      x.inScope check_5ccb4ed885ae_5.office check_5ccb4ed885ae_5.matter = .yes ∧
      allocation check_5ccb4ed885ae_5 x = .yes ∧ x.performed check_5ccb4ed885ae_5.office check_5ccb4ed885ae_5.matter = .no :=
  missing_iff _ _
example : tests check_5ccb4ed885ae_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第十四条（节选）　城市管理部门负责审批大型户外广告设施的设置。
直接负责事项
-/
def check_5ccb4ed885ae_14 : Rule := ⟨.direct, "城市管理部门", "审批大型户外广告设施的设置"⟩
theorem rule_5ccb4ed885ae_14 (x : Record) :
    assess check_5ccb4ed885ae_14 x = .missing ↔
      x.inScope check_5ccb4ed885ae_14.office check_5ccb4ed885ae_14.matter = .yes ∧
      allocation check_5ccb4ed885ae_14 x = .yes ∧ x.performed check_5ccb4ed885ae_14.office check_5ccb4ed885ae_14.matter = .no :=
  missing_iff _ _
example : tests check_5ccb4ed885ae_14 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第七条（节选）　退役军人事务部门负责与英雄烈士相关纪念设施的保护利用、监督以及烈士褒扬纪念等工作。
直接负责事项
-/
def check_d47625cdd606_7 : Rule := ⟨.direct, "退役军人事务部门", "与英雄烈士相关纪念设施的保护利用、监督以及烈士褒扬纪念等工作"⟩
theorem rule_d47625cdd606_7 (x : Record) :
    assess check_d47625cdd606_7 x = .missing ↔
      x.inScope check_d47625cdd606_7.office check_d47625cdd606_7.matter = .yes ∧
      allocation check_d47625cdd606_7 x = .yes ∧ x.performed check_d47625cdd606_7.office check_d47625cdd606_7.matter = .no :=
  missing_iff _ _
example : tests check_d47625cdd606_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文节选
第四条（节选）　民政、生态环境、住房和城乡建设、交通运输、应急管理、市场监管、城市管理等部门应当在各自职责范围内，共同做好燃放烟花爆竹管理工作。
职责分工事项
-/
def check_ce0cca7b8e26_4 : Rule := ⟨.allocated, "民政、生态环境、住房和城乡建设、交通运输、应急管理、市场监管、城市管理等部门", "共同做好燃放烟花爆竹管理工作"⟩
theorem rule_ce0cca7b8e26_4 (x : Record) :
    assess check_ce0cca7b8e26_4 x = .missing ↔
      x.inScope check_ce0cca7b8e26_4.office check_ce0cca7b8e26_4.matter = .yes ∧
      allocation check_ce0cca7b8e26_4 x = .yes ∧ x.performed check_ce0cca7b8e26_4.office check_ce0cca7b8e26_4.matter = .no :=
  missing_iff _ _
example : tests check_ce0cca7b8e26_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第四条（节选）　市、县（区）人民政府特种设备安全监督管理部门负责本行政区域内电梯安全监督管理。
直接负责事项
-/
def check_daae9d32e122_4 : Rule := ⟨.direct, "市、县（区）人民政府特种设备安全监督管理部门", "本行政区域内电梯安全监督管理"⟩
theorem rule_daae9d32e122_4 (x : Record) :
    assess check_daae9d32e122_4 x = .missing ↔
      x.inScope check_daae9d32e122_4.office check_daae9d32e122_4.matter = .yes ∧
      allocation check_daae9d32e122_4 x = .yes ∧ x.performed check_daae9d32e122_4.office check_daae9d32e122_4.matter = .no :=
  missing_iff _ _
example : tests check_daae9d32e122_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第六条（节选）　市、县（区）人民政府科学技术行政部门负责科技创新促进工作的统筹协调、组织推进、服务保障和监督管理。
直接负责事项
-/
def check_d14acd4ec34f_6 : Rule := ⟨.direct, "市、县（区）人民政府科学技术行政部门", "科技创新促进工作的统筹协调、组织推进、服务保障和监督管理"⟩
theorem rule_d14acd4ec34f_6 (x : Record) :
    assess check_d14acd4ec34f_6 x = .missing ↔
      x.inScope check_d14acd4ec34f_6.office check_d14acd4ec34f_6.matter = .yes ∧
      allocation check_d14acd4ec34f_6 x = .yes ∧ x.performed check_d14acd4ec34f_6.office check_d14acd4ec34f_6.matter = .no :=
  missing_iff _ _
example : tests check_d14acd4ec34f_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第五条（节选）　绿化委员会的办事机构负责本级绿化委员会的日常工作。
直接负责事项
-/
def check_846c0842bf23_5 : Rule := ⟨.direct, "绿化委员会的办事机构", "本级绿化委员会的日常工作"⟩
theorem rule_846c0842bf23_5 (x : Record) :
    assess check_846c0842bf23_5 x = .missing ↔
      x.inScope check_846c0842bf23_5.office check_846c0842bf23_5.matter = .yes ∧
      allocation check_846c0842bf23_5 x = .yes ∧ x.performed check_846c0842bf23_5.office check_846c0842bf23_5.matter = .no :=
  missing_iff _ _
example : tests check_846c0842bf23_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第三条（节选）　公安机关交通管理部门负责非机动车的登记和通行管理。
直接负责事项
-/
def check_b6fb4ffae0f5_3 : Rule := ⟨.direct, "公安机关交通管理部门", "非机动车的登记和通行管理"⟩
theorem rule_b6fb4ffae0f5_3 (x : Record) :
    assess check_b6fb4ffae0f5_3 x = .missing ↔
      x.inScope check_b6fb4ffae0f5_3.office check_b6fb4ffae0f5_3.matter = .yes ∧
      allocation check_b6fb4ffae0f5_3 x = .yes ∧ x.performed check_b6fb4ffae0f5_3.office check_b6fb4ffae0f5_3.matter = .no :=
  missing_iff _ _
example : tests check_b6fb4ffae0f5_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
