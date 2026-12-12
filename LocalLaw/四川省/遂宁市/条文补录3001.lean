import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第三十五条（节选）　有关的专门委员会的审议意见应当包括制定该地方性法规的必要性，
明确事项核对
-/
def check_2b25cd94db11_35 : Rule := ⟨"有关的专门委员会的审议意见", .specify, none, "包括", "制定该地方性法规的必要性", []⟩
theorem rule_2b25cd94db11_35 (e : Evidence) :
    review check_2b25cd94db11_35 e = .unmet ↔ deficient check_2b25cd94db11_35 e :=
  gap_iff check_2b25cd94db11_35 e
example : tests check_2b25cd94db11_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第五十三条（节选）　报送备案的文件，应当包括备案报告、规章正式文本和说明等文件，
明确事项核对
-/
def check_2b25cd94db11_53 : Rule := ⟨"报送备案的文件，", .specify, none, "包括", "备案报告、规章正式文本和说明等文件", []⟩
theorem rule_2b25cd94db11_53 (e : Evidence) :
    review check_2b25cd94db11_53 e = .unmet ↔ deficient check_2b25cd94db11_53 e :=
  gap_iff check_2b25cd94db11_53 e
example : tests check_2b25cd94db11_53 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《遂宁市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427dad5160f5
原文节选
第十条（节选）　建设项目的项目建议书、可行性研究报告、初步设计应当明确海绵城市建设内容和指标要求。
明确事项核对
-/
def check_e854c666f069_10 : Rule := ⟨"建设项目的项目建议书、可行性研究报告、初步设计", .specify, none, "明确", "海绵城市建设内容和指标要求", []⟩
theorem rule_e854c666f069_10 (e : Evidence) :
    review check_e854c666f069_10 e = .unmet ↔ deficient check_e854c666f069_10 e :=
  gap_iff check_e854c666f069_10 e
example : tests check_e854c666f069_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《遂宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a022ec064f
原文节选
第二十五条（节选）　拟订的选聘、续聘方案，应当包括物业服务事项、服务质量、服务收费、履行期限等主要内容。
明确事项核对
-/
def check_8fcc0df56b5b_25 : Rule := ⟨"拟订的选聘、续聘方案，", .specify, none, "包括", "物业服务事项、服务质量、服务收费、履行期限等主要内容", []⟩
theorem rule_8fcc0df56b5b_25 (e : Evidence) :
    review check_8fcc0df56b5b_25 e = .unmet ↔ deficient check_8fcc0df56b5b_25 e :=
  gap_iff check_8fcc0df56b5b_25 e
example : tests check_8fcc0df56b5b_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
