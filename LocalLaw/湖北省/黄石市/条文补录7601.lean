import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第六条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_f063caa8ad81_6 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_f063caa8ad81_6 (e : Evidence) :
    review check_f063caa8ad81_6 e = .fulfilled ∨ review check_f063caa8ad81_6 e = .exercised ∨
      review check_f063caa8ad81_6 e = .prohibited ↔ occurred check_f063caa8ad81_6 e :=
  event_iff check_f063caa8ad81_6 e
example : tests check_f063caa8ad81_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第二十三条（节选）　公共交通运营企业应当使用符合国家、行业标准并经检验合格的车辆投入运营，
正向行为及其限定核对
-/
def check_80299e21f8eb_23 : Rule :=
  ⟨"公共交通运营企业", .duty, none, "使用", "符合国家、行业标准并经检验合格的车辆投入运营"⟩
theorem rule_80299e21f8eb_23 (e : Evidence) :
    review check_80299e21f8eb_23 e = .fulfilled ∨ review check_80299e21f8eb_23 e = .exercised ∨
      review check_80299e21f8eb_23 e = .prohibited ↔ occurred check_80299e21f8eb_23 e :=
  event_iff check_80299e21f8eb_23 e
example : tests check_80299e21f8eb_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第十六条（节选）　养犬人应当承担犬只识别牌、电子标识等费用，
正向行为及其限定核对
-/
def check_10b47653f684_16 : Rule :=
  ⟨"养犬人", .duty, none, "承担", "犬只识别牌、电子标识等费用"⟩
theorem rule_10b47653f684_16 (e : Evidence) :
    review check_10b47653f684_16 e = .fulfilled ∨ review check_10b47653f684_16 e = .exercised ∨
      review check_10b47653f684_16 e = .prohibited ↔ occurred check_10b47653f684_16 e :=
  event_iff check_10b47653f684_16 e
example : tests check_10b47653f684_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十四条（节选）　商业网点建设资金可以采取企业自筹、政府投资、引进外资或者其他途径筹措。
可选行为及其限定核对
-/
def check_0b16ab7dc0c1_14 : Rule :=
  ⟨"商业网点建设资金", .option, none, "采取", "企业自筹、政府投资、引进外资或者其他途径筹措"⟩
theorem rule_0b16ab7dc0c1_14 (e : Evidence) :
    review check_0b16ab7dc0c1_14 e = .fulfilled ∨ review check_0b16ab7dc0c1_14 e = .exercised ∨
      review check_0b16ab7dc0c1_14 e = .prohibited ↔ occurred check_0b16ab7dc0c1_14 e :=
  event_iff check_0b16ab7dc0c1_14 e
example : tests check_0b16ab7dc0c1_14 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二十五条（节选）　从事餐饮、洗浴、洗染、美容美发、洗车等活动的排水户应当建设相应的沉淀池、隔油池、残渣过滤池、毛发收集池等污水预处理设施，
正向行为及其限定核对
-/
def check_81ad4ce469b3_25 : Rule :=
  ⟨"从事餐饮、洗浴、洗染、美容美发、洗车等活动的排水户", .duty, none, "建设", "相应的沉淀池、隔油池、残渣过滤池、毛发收集池等污水预处理设施"⟩
theorem rule_81ad4ce469b3_25 (e : Evidence) :
    review check_81ad4ce469b3_25 e = .fulfilled ∨ review check_81ad4ce469b3_25 e = .exercised ∨
      review check_81ad4ce469b3_25 e = .prohibited ↔ occurred check_81ad4ce469b3_25 e :=
  event_iff check_81ad4ce469b3_25 e
example : tests check_81ad4ce469b3_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十六条（节选）　县（市、区）城市管理部门应当指导街道办事处、乡镇人民政府，
正向行为及其限定核对
-/
def check_87aa5a181f3a_26 : Rule :=
  ⟨"县（市、区）城市管理部门", .duty, none, "指导", "街道办事处、乡镇人民政府"⟩
theorem rule_87aa5a181f3a_26 (e : Evidence) :
    review check_87aa5a181f3a_26 e = .fulfilled ∨ review check_87aa5a181f3a_26 e = .exercised ∨
      review check_87aa5a181f3a_26 e = .prohibited ↔ occurred check_87aa5a181f3a_26 e :=
  event_iff check_87aa5a181f3a_26 e
example : tests check_87aa5a181f3a_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十五条（节选）　在道路上行驶的车辆应当保持外形完好、车体整洁。
正向行为及其限定核对
-/
def check_87aa5a181f3a_35 : Rule :=
  ⟨"在道路上行驶的车辆", .duty, none, "保持", "外形完好、车体整洁"⟩
theorem rule_87aa5a181f3a_35 (e : Evidence) :
    review check_87aa5a181f3a_35 e = .fulfilled ∨ review check_87aa5a181f3a_35 e = .exercised ∨
      review check_87aa5a181f3a_35 e = .prohibited ↔ occurred check_87aa5a181f3a_35 e :=
  event_iff check_87aa5a181f3a_35 e
example : tests check_87aa5a181f3a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第九条（节选）　海绵城市规划和建设应当尊重自然地势地貌，
正向行为及其限定核对
-/
def check_1dc2b558c1ff_9 : Rule :=
  ⟨"海绵城市规划和建设", .duty, none, "尊重", "自然地势地貌"⟩
theorem rule_1dc2b558c1ff_9 (e : Evidence) :
    review check_1dc2b558c1ff_9 e = .fulfilled ∨ review check_1dc2b558c1ff_9 e = .exercised ∨
      review check_1dc2b558c1ff_9 e = .prohibited ↔ occurred check_1dc2b558c1ff_9 e :=
  event_iff check_1dc2b558c1ff_9 e
example : tests check_1dc2b558c1ff_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
