import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三十二条（节选）　在保护区内违反其他法律规定的，由县级以上人民政府有关部门依照有关法律法规的规定处理。
明列经办方与办理记录
-/
def check_1194d1dd4b28_32 : Rule :=
  ⟨"在保护区内违反其他法律规定的，", "县级以上人民政府有关部门", .listed, "依照有关法律法规的规定处理"⟩
theorem rule_1194d1dd4b28_32 (e : Evidence) :
    recorded check_1194d1dd4b28_32 e = true ↔ e.inScope check_1194d1dd4b28_32.context = true ∧
      e.sameMatter = true ∧ required check_1194d1dd4b28_32 e :=
  recorded_iff check_1194d1dd4b28_32 e
example : tests check_1194d1dd4b28_32 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第三十九条（节选）　乡镇人民政府及其负责人授意、指使、强令乡镇财政机构及其人员违法办理财政财务事项的，由县（市、区）人民政府依法给予处分。
明列经办方与办理记录
-/
def check_a3165bd450e6_39 : Rule :=
  ⟨"乡镇人民政府及其负责人授意、指使、强令乡镇财政机构及其人员违法办理财政财务事项的，", "县（市、区）人民政府", .listed, "依法给予处分"⟩
theorem rule_a3165bd450e6_39 (e : Evidence) :
    recorded check_a3165bd450e6_39 e = true ↔ e.inScope check_a3165bd450e6_39.context = true ∧
      e.sameMatter = true ∧ required check_a3165bd450e6_39 e :=
  recorded_iff check_a3165bd450e6_39 e
example : tests check_a3165bd450e6_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01851a4ff0fa165c
原文节选
第十四条（节选）　在省人民代表大会闭会期间，常务委员会可以任免省人民代表大会专门委员会的个别副主任委员和部分委员，由主任会议提名，常务委员会会议通过。
明列经办方与办理记录
-/
def check_6b30b4b9e108_14 : Rule :=
  ⟨"在省人民代表大会闭会期间，常务委员会可以任免省人民代表大会专门委员会的个别副主任委员和部分委员，", "主任会议", .listed, "提名，常务委员会会议通过"⟩
theorem rule_6b30b4b9e108_14 (e : Evidence) :
    recorded check_6b30b4b9e108_14 e = true ↔ e.inScope check_6b30b4b9e108_14.context = true ∧
      e.sameMatter = true ∧ required check_6b30b4b9e108_14 e :=
  recorded_iff check_6b30b4b9e108_14 e
example : tests check_6b30b4b9e108_14 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省商品修理、更换、退货责任规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286977502812
原文节选
第二十一条（节选）　经营者未依照本规定履行商品修理、更换、退货责任的，或者履行商品修理责任时使用不符合该产品技术要求的零部件的，由技术监督行政管理部门或者工商行政管理部门按照《中华人民共和国产品质量法》、《中华人民共和国消费者权益保护法》的有关规定处理。
备选经办方的同案记录
-/
def check_4ca434741c2d_21 : Rule :=
  ⟨"经营者未依照本规定履行商品修理、更换、退货责任的，或者履行商品修理责任时使用不符合该产品技术要求的零部件的，", "技术监督行政管理部门", .either "工商行政管理部门", "按照《中华人民共和国产品质量法》、《中华人民共和国消费者权益保护法》的有关规定处理"⟩
theorem rule_4ca434741c2d_21 (e : Evidence) :
    recorded check_4ca434741c2d_21 e = true ↔ e.inScope check_4ca434741c2d_21.context = true ∧
      e.sameMatter = true ∧ required check_4ca434741c2d_21 e :=
  recorded_iff check_4ca434741c2d_21 e
example : tests check_4ca434741c2d_21 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《湖南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d68e7a80949f3
原文节选
第五十三条（节选）　常务委员会法制工作委员会编制地方立法技术规范，由主任会议通过后实施。
明列经办方与办理记录
-/
def check_fc8a9b27dd84_53 : Rule :=
  ⟨"常务委员会法制工作委员会编制地方立法技术规范，", "主任会议", .listed, "通过后实施"⟩
theorem rule_fc8a9b27dd84_53 (e : Evidence) :
    recorded check_fc8a9b27dd84_53 e = true ↔ e.inScope check_fc8a9b27dd84_53.context = true ∧
      e.sameMatter = true ∧ required check_fc8a9b27dd84_53 e :=
  recorded_iff check_fc8a9b27dd84_53 e
example : tests check_fc8a9b27dd84_53 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十一条（节选）　被批准服现役的应征公民，是在职职工的，由原单位发给离职当月的全部工资、奖金和各种补贴。
明列经办方与办理记录
-/
def check_aee67845f267_31 : Rule :=
  ⟨"被批准服现役的应征公民，是在职职工的，", "原单位", .listed, "发给离职当月的全部工资、奖金和各种补贴"⟩
theorem rule_aee67845f267_31 (e : Evidence) :
    recorded check_aee67845f267_31 e = true ↔ e.inScope check_aee67845f267_31.context = true ∧
      e.sameMatter = true ∧ required check_aee67845f267_31 e :=
  recorded_iff check_aee67845f267_31 e
example : tests check_aee67845f267_31 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f2640fb54c6a
原文节选
第二十一条（节选）　对弄虚作假取得爱国卫生荣誉称号或者取得荣誉称号后卫生质量下降已不符合标准的，由授予机关取消其荣誉称号，并予以通报批评。
明列经办方与办理记录
-/
def check_e37cac71110d_21 : Rule :=
  ⟨"对弄虚作假取得爱国卫生荣誉称号或者取得荣誉称号后卫生质量下降已不符合标准的，", "授予机关", .listed, "取消其荣誉称号，并予以通报批评"⟩
theorem rule_e37cac71110d_21 (e : Evidence) :
    recorded check_e37cac71110d_21 e = true ↔ e.inScope check_e37cac71110d_21.context = true ∧
      e.sameMatter = true ∧ required check_e37cac71110d_21 e :=
  recorded_iff check_e37cac71110d_21 e
example : tests check_e37cac71110d_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十九条（节选）　县级以上人民政府有关部门和社会科学界联合会不依法履行社会科学普及职责的,由同级人民政府责令限期改正,对有关负责人和直接责任人员依法给予处分,并通报批评。
明列经办方与办理记录
-/
def check_2944a0f4e6bb_19 : Rule :=
  ⟨"县级以上人民政府有关部门和社会科学界联合会不依法履行社会科学普及职责的,", "同级人民政府", .listed, "责令限期改正,对有关负责人和直接责任人员依法给予处分,并通报批评"⟩
theorem rule_2944a0f4e6bb_19 (e : Evidence) :
    recorded check_2944a0f4e6bb_19 e = true ↔ e.inScope check_2944a0f4e6bb_19.context = true ∧
      e.sameMatter = true ∧ required check_2944a0f4e6bb_19 e :=
  recorded_iff check_2944a0f4e6bb_19 e
example : tests check_2944a0f4e6bb_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67513b643aa
原文节选
第二十四条（节选）　挤占科普设施或者挪作他用的，由科学技术行政部门责令其改正，限期恢复原用途。
明列经办方与办理记录
-/
def check_b78ca03ad620_24 : Rule :=
  ⟨"挤占科普设施或者挪作他用的，", "科学技术行政部门", .listed, "责令其改正，限期恢复原用途"⟩
theorem rule_b78ca03ad620_24 (e : Evidence) :
    recorded check_b78ca03ad620_24 e = true ↔ e.inScope check_b78ca03ad620_24.context = true ∧
      e.sameMatter = true ∧ required check_b78ca03ad620_24 e :=
  recorded_iff check_b78ca03ad620_24 e
example : tests check_b78ca03ad620_24 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第三十六条（节选）　缴纳义务人采取虚构事实、隐瞒真相等手段骗取退付非税收入的，由县级以上人民政府有关部门和执收单位按照职责分工责令其返还非税收入款项。
明列经办方与办理记录
-/
def check_a3755dbfc8d0_36 : Rule :=
  ⟨"缴纳义务人采取虚构事实、隐瞒真相等手段骗取退付非税收入的，", "县级以上人民政府有关部门和执收单位", .listed, "按照职责分工责令其返还非税收入款项"⟩
theorem rule_a3755dbfc8d0_36 (e : Evidence) :
    recorded check_a3755dbfc8d0_36 e = true ↔ e.inScope check_a3755dbfc8d0_36.context = true ∧
      e.sameMatter = true ∧ required check_a3755dbfc8d0_36 e :=
  recorded_iff check_a3755dbfc8d0_36 e
example : tests check_a3755dbfc8d0_36 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
