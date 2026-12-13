import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第三条（节选）　本条例所称养犬人，是指饲养、管理犬只的单位和个人。
定义的列明主体择一核对
-/
def check_c6901a439bd2_3 : Rule :=
  ⟨"养犬人", "饲养、管理犬只", "单位", ["个人"]⟩
theorem rule_c6901a439bd2_3 (e : Evidence) :
    review check_c6901a439bd2_3 e = .matched ↔ fits check_c6901a439bd2_3 e :=
  matched_iff check_c6901a439bd2_3 e
example : tests check_c6901a439bd2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .matched, .matched, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二条（节选）　本条例所称古树，是指树龄在一百年以上的树木。
定义的属类与限定语核对
-/
def check_c600f3dcce7b_2 : Rule :=
  ⟨"古树", "树龄在一百年以上", "树木", []⟩
theorem rule_c600f3dcce7b_2 (e : Evidence) :
    review check_c600f3dcce7b_2 e = .matched ↔ fits check_c600f3dcce7b_2 e :=
  matched_iff check_c600f3dcce7b_2 e
example : tests check_c600f3dcce7b_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第二条（节选）　本条例所称城市公共客运交通是指利用公共汽车、电车、轮渡等交通工具，按照规定的线路、站点（码头）和时间，为公众提供客运服务的活动。
定义的属类与限定语核对
-/
def check_1af9c50b099a_2 : Rule :=
  ⟨"城市公共客运交通", "利用公共汽车、电车、轮渡等交通工具，按照规定的线路、站点（码头）和时间，为公众提供客运服务", "活动", []⟩
theorem rule_1af9c50b099a_2 (e : Evidence) :
    review check_1af9c50b099a_2 e = .matched ↔ fits check_1af9c50b099a_2 e :=
  matched_iff check_1af9c50b099a_2 e
example : tests check_1af9c50b099a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第三十九条（节选）　本条例所称桥下空间，是指城市桥梁垂直投影范围内的空间区域。
定义的属类与限定语核对
-/
def check_3bfa5491c2b0_39 : Rule :=
  ⟨"桥下空间", "城市桥梁垂直投影范围内", "空间区域", []⟩
theorem rule_3bfa5491c2b0_39 (e : Evidence) :
    review check_3bfa5491c2b0_39 e = .matched ↔ fits check_3bfa5491c2b0_39 e :=
  matched_iff check_3bfa5491c2b0_39 e
example : tests check_3bfa5491c2b0_39 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第三条（节选）　本条例所称多元化解纠纷，是指协调联动和解、调解、行政裁决、行政复议、仲裁、诉讼等纠纷解决途径，形成有机衔接、相互协调的纠纷化解体系，依法为当事人提供公平公正、便捷高效的纠纷化解服务。
定义的属类与限定语核对
-/
def check_a15f76180be2_3 : Rule :=
  ⟨"多元化解纠纷", "协调联动和解、调解、行政裁决、行政复议、仲裁、诉讼等纠纷解决途径，形成有机衔接、相互协调的纠纷化解体系，依法为当事人提供公平公正、便捷高效", "纠纷化解服务", []⟩
theorem rule_a15f76180be2_3 (e : Evidence) :
    review check_a15f76180be2_3 e = .matched ↔ fits check_a15f76180be2_3 e :=
  matched_iff check_a15f76180be2_3 e
example : tests check_a15f76180be2_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第十六条（节选）　本条例所称少数民族企业是指以生产、加工、经营少数民族特需用品为主的企业，以少数民族为主要服务对象的企业，以及由少数民族公民兴办并以少数民族职工为主的企业。
定义的属类与限定语核对
-/
def check_99f506cd5744_16 : Rule :=
  ⟨"少数民族企业", "以生产、加工、经营少数民族特需用品为主的企业，以少数民族为主要服务对象的企业，以及由少数民族公民兴办并以少数民族职工为主", "企业", []⟩
theorem rule_99f506cd5744_16 (e : Evidence) :
    review check_99f506cd5744_16 e = .matched ↔ fits check_99f506cd5744_16 e :=
  matched_iff check_99f506cd5744_16 e
example : tests check_99f506cd5744_16 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第三条（节选）　本条例所称建筑节能，是指在居住建筑和公共建筑的规划、设计、建造和使用过程中，通过执行现行建筑节能标准，提高建筑围护结构热工性能，采用节能型用能系统和可再生能源利用系统，切实降低建筑能源消耗的活动。
定义的属类与限定语核对
-/
def check_72b048b017f6_3 : Rule :=
  ⟨"建筑节能", "在居住建筑和公共建筑的规划、设计、建造和使用过程中，通过执行现行建筑节能标准，提高建筑围护结构热工性能，采用节能型用能系统和可再生能源利用系统，切实降低建筑能源消耗", "活动", []⟩
theorem rule_72b048b017f6_3 (e : Evidence) :
    review check_72b048b017f6_3 e = .matched ↔ fits check_72b048b017f6_3 e :=
  matched_iff check_72b048b017f6_3 e
example : tests check_72b048b017f6_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第三条（节选）　本条例所称志愿者，是指不以获取报酬为目的，自愿奉献时间、智力、体力和技能等，为他人和社会提供公益服务的自然人。
定义的属类与限定语核对
-/
def check_365b5dc7a592_3 : Rule :=
  ⟨"志愿者", "不以获取报酬为目的，自愿奉献时间、智力、体力和技能等，为他人和社会提供公益服务", "自然人", []⟩
theorem rule_365b5dc7a592_3 (e : Evidence) :
    review check_365b5dc7a592_3 e = .matched ↔ fits check_365b5dc7a592_3 e :=
  matched_iff check_365b5dc7a592_3 e
example : tests check_365b5dc7a592_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第二条（节选）　本条例所称法律援助，是指由政府设立的法律援助机构组织法律援助人员对经济困难的公民和法律规定的其他人员提供无偿的法律服务。
定义的属类与限定语核对
-/
def check_f08b8d734dc0_2 : Rule :=
  ⟨"法律援助", "由政府设立的法律援助机构组织法律援助人员对经济困难的公民和法律规定的其他人员提供无偿", "法律服务", []⟩
theorem rule_f08b8d734dc0_2 (e : Evidence) :
    review check_f08b8d734dc0_2 e = .matched ↔ fits check_f08b8d734dc0_2 e :=
  matched_iff check_f08b8d734dc0_2 e
example : tests check_f08b8d734dc0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
