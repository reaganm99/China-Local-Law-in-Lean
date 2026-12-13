import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《江西阳际峰国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1c9cabf5e6658
原文节选
第十五条（节选）　保护区管理机构应当设立界碑界桩、电子标识或者电子围栏等界线标志。
正向行为及其限定核对
-/
def check_af16bb8c4a13_15 : Rule :=
  ⟨"保护区管理机构", .duty, none, "设立", "界碑界桩、电子标识或者电子围栏等界线标志"⟩
theorem rule_af16bb8c4a13_15 (e : Evidence) :
    review check_af16bb8c4a13_15 e = .fulfilled ∨ review check_af16bb8c4a13_15 e = .exercised ∨
      review check_af16bb8c4a13_15 e = .prohibited ↔ occurred check_af16bb8c4a13_15 e :=
  event_iff check_af16bb8c4a13_15 e
example : tests check_af16bb8c4a13_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹰潭市信江饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a71fb06c0806
原文节选
第二十条（节选）　新建污水集中处理设施的出水水质应当达到《城镇污水处理厂污染物排放标准》一级A标准，
正向行为及其限定核对
-/
def check_b61346a612a5_20 : Rule :=
  ⟨"新建污水集中处理设施的出水水质", .duty, none, "达到", "《城镇污水处理厂污染物排放标准》一级A标准"⟩
theorem rule_b61346a612a5_20 (e : Evidence) :
    review check_b61346a612a5_20 e = .fulfilled ∨ review check_b61346a612a5_20 e = .exercised ∨
      review check_b61346a612a5_20 e = .prohibited ↔ occurred check_b61346a612a5_20 e :=
  event_iff check_b61346a612a5_20 e
example : tests check_b61346a612a5_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹰潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e094030dc205a
原文节选
第六条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
正向行为及其限定核对
-/
def check_5847a1d72e0f_6 : Rule :=
  ⟨"企业事业单位、社会团体、其他组织和个人", .duty, (some "积极"), "参与", "文明行为促进工作"⟩
theorem rule_5847a1d72e0f_6 (e : Evidence) :
    review check_5847a1d72e0f_6 e = .fulfilled ∨ review check_5847a1d72e0f_6 e = .exercised ∨
      review check_5847a1d72e0f_6 e = .prohibited ↔ occurred check_5847a1d72e0f_6 e :=
  event_iff check_5847a1d72e0f_6 e
example : tests check_5847a1d72e0f_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《鹰潭市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b388ba51e297e
原文节选
第六条（节选）　海绵城市规划和建设应当尊重自然地形地貌和天然水系，
正向行为及其限定核对
-/
def check_d0f5bd8db979_6 : Rule :=
  ⟨"海绵城市规划和建设", .duty, none, "尊重", "自然地形地貌和天然水系"⟩
theorem rule_d0f5bd8db979_6 (e : Evidence) :
    review check_d0f5bd8db979_6 e = .fulfilled ∨ review check_d0f5bd8db979_6 e = .exercised ∨
      review check_d0f5bd8db979_6 e = .prohibited ↔ occurred check_d0f5bd8db979_6 e :=
  event_iff check_d0f5bd8db979_6 e
example : tests check_d0f5bd8db979_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《鹰潭市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128287cf66b49
原文节选
第十六条（节选）　起草法规草案应当进行调查研究，
正向行为及其限定核对
-/
def check_ac889c8e4b5b_16 : Rule :=
  ⟨"起草法规草案", .duty, none, "进行", "调查研究"⟩
theorem rule_ac889c8e4b5b_16 (e : Evidence) :
    review check_ac889c8e4b5b_16 e = .fulfilled ∨ review check_ac889c8e4b5b_16 e = .exercised ∨
      review check_ac889c8e4b5b_16 e = .prohibited ↔ occurred check_ac889c8e4b5b_16 e :=
  event_iff check_ac889c8e4b5b_16 e
example : tests check_ac889c8e4b5b_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
