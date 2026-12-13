import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第五十五条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_b974e8d83f89_55 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_b974e8d83f89_55 (e : Evidence) :
    review check_b974e8d83f89_55 e = .fulfilled ∨ review check_b974e8d83f89_55 e = .exercised ∨
      review check_b974e8d83f89_55 e = .prohibited ↔ occurred check_b974e8d83f89_55 e :=
  event_iff check_b974e8d83f89_55 e
example : tests check_b974e8d83f89_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十六条（节选）　市、县两级有关主管部门应当指导乡镇人民政府、街道办事处和村民委员会以及各类管线设施运营企业规范农村各类管线建设，
正向行为及其限定核对
-/
def check_3599a8bb4526_46 : Rule :=
  ⟨"市、县两级有关主管部门", .duty, none, "指导", "乡镇人民政府、街道办事处和村民委员会以及各类管线设施运营企业规范农村各类管线建设"⟩
theorem rule_3599a8bb4526_46 (e : Evidence) :
    review check_3599a8bb4526_46 e = .fulfilled ∨ review check_3599a8bb4526_46 e = .exercised ∨
      review check_3599a8bb4526_46 e = .prohibited ↔ occurred check_3599a8bb4526_46 e :=
  event_iff check_3599a8bb4526_46 e
example : tests check_3599a8bb4526_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十一条（节选）　畜禽养殖设施应当保持整洁、卫生，
正向行为及其限定核对
-/
def check_3599a8bb4526_51 : Rule :=
  ⟨"畜禽养殖设施", .duty, none, "保持", "整洁、卫生"⟩
theorem rule_3599a8bb4526_51 (e : Evidence) :
    review check_3599a8bb4526_51 e = .fulfilled ∨ review check_3599a8bb4526_51 e = .exercised ∨
      review check_3599a8bb4526_51 e = .prohibited ↔ occurred check_3599a8bb4526_51 e :=
  event_iff check_3599a8bb4526_51 e
example : tests check_3599a8bb4526_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第七条（节选）　城市绿化植物的选择，应当符合相应的技术标准和规范，
正向行为及其限定核对
-/
def check_27b322dc3cb1_7 : Rule :=
  ⟨"城市绿化植物的选择，", .duty, none, "符合", "相应的技术标准和规范"⟩
theorem rule_27b322dc3cb1_7 (e : Evidence) :
    review check_27b322dc3cb1_7 e = .fulfilled ∨ review check_27b322dc3cb1_7 e = .exercised ∨
      review check_27b322dc3cb1_7 e = .prohibited ↔ occurred check_27b322dc3cb1_7 e :=
  event_iff check_27b322dc3cb1_7 e
example : tests check_27b322dc3cb1_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第二十三条（节选）　闲置土地和逾期三个月未开工建设的建设项目用地，土地使用权人和建设单位应当进行临时绿化，
正向行为及其限定核对
-/
def check_27b322dc3cb1_23 : Rule :=
  ⟨"闲置土地和逾期三个月未开工建设的建设项目用地，土地使用权人和建设单位", .duty, none, "进行", "临时绿化"⟩
theorem rule_27b322dc3cb1_23 (e : Evidence) :
    review check_27b322dc3cb1_23 e = .fulfilled ∨ review check_27b322dc3cb1_23 e = .exercised ∨
      review check_27b322dc3cb1_23 e = .prohibited ↔ occurred check_27b322dc3cb1_23 e :=
  event_iff check_27b322dc3cb1_23 e
example : tests check_27b322dc3cb1_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十三条（节选）　在奇和洞遗址保护范围和建设控制地带内，不得建设污染遗址及其环境风貌的设施，
禁止行为与对象同案核对
-/
def check_dc40a8f26159_13 : Rule :=
  ⟨"在奇和洞遗址保护范围和建设控制地带内，", .ban, none, "建设", "污染遗址及其环境风貌的设施"⟩
theorem rule_dc40a8f26159_13 (e : Evidence) :
    review check_dc40a8f26159_13 e = .fulfilled ∨ review check_dc40a8f26159_13 e = .exercised ∨
      review check_dc40a8f26159_13 e = .prohibited ↔ occurred check_dc40a8f26159_13 e :=
  event_iff check_dc40a8f26159_13 e
example : tests check_dc40a8f26159_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第二十条（节选）　对列入保护名录的非物质文化遗产代表性项目的代表性传承人，文化主管部门可以予以适当补助、资助，
可选行为及其限定核对
-/
def check_c731c0733e39_20 : Rule :=
  ⟨"对列入保护名录的非物质文化遗产代表性项目的代表性传承人，文化主管部门", .option, none, "予以", "适当补助、资助"⟩
theorem rule_c731c0733e39_20 (e : Evidence) :
    review check_c731c0733e39_20 e = .fulfilled ∨ review check_c731c0733e39_20 e = .exercised ∨
      review check_c731c0733e39_20 e = .prohibited ↔ occurred check_c731c0733e39_20 e :=
  event_iff check_c731c0733e39_20 e
example : tests check_c731c0733e39_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《龙岩市户外广告和招牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b85e36051e51
原文节选
第九条（节选）　使用电子显示装置或者产生声音的户外广告和招牌，应当符合国家标准，
正向行为及其限定核对
-/
def check_3da722b0da77_9 : Rule :=
  ⟨"使用电子显示装置或者产生声音的户外广告和招牌，", .duty, none, "符合", "国家标准"⟩
theorem rule_3da722b0da77_9 (e : Evidence) :
    review check_3da722b0da77_9 e = .fulfilled ∨ review check_3da722b0da77_9 e = .exercised ∨
      review check_3da722b0da77_9 e = .prohibited ↔ occurred check_3da722b0da77_9 e :=
  event_iff check_3da722b0da77_9 e
example : tests check_3da722b0da77_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
