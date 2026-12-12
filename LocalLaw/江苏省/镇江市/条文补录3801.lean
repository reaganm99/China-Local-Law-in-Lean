import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《镇江市城乡网格化社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a57021fd83182
原文节选
第三条（节选）　城乡网格化社会治理应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
原则适用核对
-/
def check_93acef6c4369_3 : Rule := ⟨"城乡网格化社会治理", none, .principle, "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则",
    "党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则", [], none⟩
theorem rule_93acef6c4369_3 (e : Evidence) :
    review check_93acef6c4369_3 e = .unmet ↔ gap check_93acef6c4369_3 e :=
  gap_iff check_93acef6c4369_3 e
example : tests check_93acef6c4369_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第二十五条（节选）　公众聚集场所、使用期超过十五年或者故障频发的电梯，使用单位和维护保养单位应当根据电梯运行的实际状况，增加维护保养频次和维护保养项目。
办理依据核对
-/
def check_e68a25aa4d11_25 : Rule := ⟨"公众聚集场所、使用期超过十五年或者故障频发的电梯，使用单位和维护保养单位", none, .basedOn, "电梯运行的实际状况",
    "电梯运行的实际状况", [], some "增加维护保养频次和维护保养项目"⟩
theorem rule_e68a25aa4d11_25 (e : Evidence) :
    review check_e68a25aa4d11_25 e = .unmet ↔ gap check_e68a25aa4d11_25 e :=
  gap_iff check_e68a25aa4d11_25 e
example : tests check_e68a25aa4d11_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《镇江市非物质文化遗产项目代表性传承人条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ee27a724a
原文节选
第八条（节选）　非遗代表性传承人的认定应当遵循公开公正、分类认定、师辈优先、争议排除原则。
原则适用核对
-/
def check_7da007a04c20_8 : Rule := ⟨"非遗代表性传承人的认定", none, .principle, "公开公正、分类认定、师辈优先、争议排除原则",
    "公开公正、分类认定、师辈优先、争议排除原则", [], none⟩
theorem rule_7da007a04c20_8 (e : Evidence) :
    review check_7da007a04c20_8 e = .unmet ↔ gap check_7da007a04c20_8 e :=
  gap_iff check_7da007a04c20_8 e
example : tests check_7da007a04c20_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《镇江香醋保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ca3904ad
原文节选
第四条（节选）　镇江香醋保护工作应当遵循质量至上、品牌保护和传承发展原则。
原则适用核对
-/
def check_f257aa95d353_4 : Rule := ⟨"镇江香醋保护工作", none, .principle, "质量至上、品牌保护和传承发展原则",
    "质量至上、品牌保护和传承发展原则", [], none⟩
theorem rule_f257aa95d353_4 (e : Evidence) :
    review check_f257aa95d353_4 e = .unmet ↔ gap check_f257aa95d353_4 e :=
  gap_iff check_f257aa95d353_4 e
example : tests check_f257aa95d353_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
