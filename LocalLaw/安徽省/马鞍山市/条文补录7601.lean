import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第九条（节选）　各级人民政府及有关部门应当严格落实全国统一的市场准入负面清单，
正向行为及其限定核对
-/
def check_1135e221887c_9 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, (some "严格"), "落实", "全国统一的市场准入负面清单"⟩
theorem rule_1135e221887c_9 (e : Evidence) :
    review check_1135e221887c_9 e = .fulfilled ∨ review check_1135e221887c_9 e = .exercised ∨
      review check_1135e221887c_9 e = .prohibited ↔ occurred check_1135e221887c_9 e :=
  event_iff check_1135e221887c_9 e
example : tests check_1135e221887c_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《马鞍山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bd34c6edd
原文节选
第五条（节选）　起草小组应当进行调查研究，
正向行为及其限定核对
-/
def check_314279e63fed_5 : Rule :=
  ⟨"起草小组", .duty, none, "进行", "调查研究"⟩
theorem rule_314279e63fed_5 (e : Evidence) :
    review check_314279e63fed_5 e = .fulfilled ∨ review check_314279e63fed_5 e = .exercised ∨
      review check_314279e63fed_5 e = .prohibited ↔ occurred check_314279e63fed_5 e :=
  event_iff check_314279e63fed_5 e
example : tests check_314279e63fed_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《马鞍山市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c3fec3a540f
原文节选
第五条（节选）　文物和博物馆单位法定代表人或者文物所有人、使用人是文物安全直接责任人，应当加强文物安全管理，
正向行为及其限定核对
-/
def check_ca0e308ea003_5 : Rule :=
  ⟨"文物和博物馆单位法定代表人或者文物所有人、使用人是文物安全直接责任人，", .duty, none, "加强", "文物安全管理"⟩
theorem rule_ca0e308ea003_5 (e : Evidence) :
    review check_ca0e308ea003_5 e = .fulfilled ∨ review check_ca0e308ea003_5 e = .exercised ∨
      review check_ca0e308ea003_5 e = .prohibited ↔ occurred check_ca0e308ea003_5 e :=
  event_iff check_ca0e308ea003_5 e
example : tests check_ca0e308ea003_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
