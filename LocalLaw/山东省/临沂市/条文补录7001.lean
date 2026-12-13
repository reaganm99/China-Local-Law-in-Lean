import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第十八条（节选）　目录清单之外的，一律不得收取。
条件与规范方向核对
-/
def check_4042fff46363_18 : Rule :=
  ⟨"目录清单之外", .condition, "一律", .ban, "收取"⟩
theorem rule_4042fff46363_18 (e : Evidence) :
    (review check_4042fff46363_18 e = .missing ∨ review check_4042fff46363_18 e = .prohibited) ↔
    conflict check_4042fff46363_18 e := conflict_iff check_4042fff46363_18 e
example : tests check_4042fff46363_18 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第三十四条（节选）　经测定，室内温度达不到规定标准，属于供热企业原因的，供热企业应当在采取整改措施后进行复测。
条件与规范方向核对
-/
def check_48a761f06ac4_34 : Rule :=
  ⟨"经测定，室内温度达不到规定标准，属于供热企业原因", .condition, "供热企业", .duty, "在采取整改措施后进行复测"⟩
theorem rule_48a761f06ac4_34 (e : Evidence) :
    (review check_48a761f06ac4_34 e = .missing ∨ review check_48a761f06ac4_34 e = .prohibited) ↔
    conflict check_48a761f06ac4_34 e := conflict_iff check_48a761f06ac4_34 e
example : tests check_48a761f06ac4_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二十六条（节选）　城镇户外广告设施空置的，设置者应当临时设置宣传社会主义核心价值观、沂蒙精神和体现地方历史文化特色等内容的公益性广告。
条件与规范方向核对
-/
def check_0321c164980a_26 : Rule :=
  ⟨"城镇户外广告设施空置", .condition, "设置者", .duty, "临时设置宣传社会主义核心价值观、沂蒙精神和体现地方历史文化特色等内容的公益性广告"⟩
theorem rule_0321c164980a_26 (e : Evidence) :
    (review check_0321c164980a_26 e = .missing ∨ review check_0321c164980a_26 e = .prohibited) ↔
    conflict check_0321c164980a_26 e := conflict_iff check_0321c164980a_26 e
example : tests check_0321c164980a_26 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第十五条（节选）　对列入保护名录内尚未认定为文物的红色文化物质资源，符合文物认定标准的，市、县（区）人民政府应当根据其历史、艺术、科学价值，依法认定为文物。
条件与规范方向核对
-/
def check_8f262eb76525_15 : Rule :=
  ⟨"对列入保护名录内尚未认定为文物的红色文化物质资源，符合文物认定标准", .condition, "市、县（区）人民政府", .duty, "根据其历史、艺术、科学价值，依法认定为文物"⟩
theorem rule_8f262eb76525_15 (e : Evidence) :
    (review check_8f262eb76525_15 e = .missing ∨ review check_8f262eb76525_15 e = .prohibited) ↔
    conflict check_8f262eb76525_15 e := conflict_iff check_8f262eb76525_15 e
example : tests check_8f262eb76525_15 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第十一条（节选）　因划定、调整饮用水水源保护区或者保护范围，给饮用水水源保护区或者保护范围内的公民、法人或者其他组织的合法财产造成损失的，应当依法给予补偿。
条件与规范方向核对
-/
def check_24b216551924_11 : Rule :=
  ⟨"因划定、调整饮用水水源保护区或者保护范围，给饮用水水源保护区或者保护范围内的公民、法人或者其他组织的合法财产造成损失", .condition, "", .duty, "依法给予补偿"⟩
theorem rule_24b216551924_11 (e : Evidence) :
    (review check_24b216551924_11 e = .missing ∨ review check_24b216551924_11 e = .prohibited) ↔
    conflict check_24b216551924_11 e := conflict_iff check_24b216551924_11 e
example : tests check_24b216551924_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
