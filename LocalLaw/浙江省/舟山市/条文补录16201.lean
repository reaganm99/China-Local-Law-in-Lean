import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三条（节选）　本市城市建成区、风景名胜区和县人民政府所在地镇、中心镇建成区及经济开发区、工业园区等实行城市化管理的区域以及市、县（区）人民政府划定并公布的其他区域为重点管理区。
分句明示机构与承办事项
-/
def check_771c48d5516c_3 : Rule :=
  ⟨"本市城市建成区、风景名胜区和县人民政府所在地镇、中心镇建成区及经济开发区、工业园区等实行城市化管理的区域以及市、县（区）人民政府", "划定并公布的其他区域为重点管理区", .responsible⟩
theorem rule_771c48d5516c_3 (e : Evidence) :
    review check_771c48d5516c_3 e = finding check_771c48d5516c_3.role true ↔ e.sameCase = true ∧
    e.identity check_771c48d5516c_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_771c48d5516c_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_771c48d5516c_3.office check_771c48d5516c_3.remit = .yes :=
  seen_iff check_771c48d5516c_3 e
example : tests check_771c48d5516c_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第六条（节选）　综合行政执法部门负责违法携犬出户、养犬影响市容和污染环境卫生等违法行为的查处，犬只收容处置，重点管理区弃养犬、走失犬、无主犬的捕捉工作。
分句明示机构与承办事项
-/
def check_771c48d5516c_6 : Rule :=
  ⟨"综合行政执法部门", "负责违法携犬出户、养犬影响市容和污染环境卫生等违法行为的查处，犬只收容处置，重点管理区弃养犬、走失犬、无主犬的捕捉工作", .responsible⟩
theorem rule_771c48d5516c_6 (e : Evidence) :
    review check_771c48d5516c_6 e = finding check_771c48d5516c_6.role true ↔ e.sameCase = true ∧
    e.identity check_771c48d5516c_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_771c48d5516c_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_771c48d5516c_6.office check_771c48d5516c_6.remit = .yes :=
  seen_iff check_771c48d5516c_6 e
example : tests check_771c48d5516c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第五条（节选）　发展改革、民政、财政、生态环境、自然资源和规划、住房城乡建设、交通运输、水利、文广旅体、卫生健康、应急、市场监督管理、城市管理、海洋渔业、民族宗教、海事和公安等部门按照规定,履行风景区的有关监督管理职责。
分句明示机构与承办事项
-/
def check_c9b5e131215f_5 : Rule :=
  ⟨"发展改革、民政、财政、生态环境、自然资源和规划、住房城乡建设、交通运输、水利、文广旅体、卫生健康、应急、市场监督管理、城市管理、海洋渔业、民族宗教、海事和公安等部门", "按照规定,履行风景区的有关监督管理职责", .responsible⟩
theorem rule_c9b5e131215f_5 (e : Evidence) :
    review check_c9b5e131215f_5 e = finding check_c9b5e131215f_5.role true ↔ e.sameCase = true ∧
    e.identity check_c9b5e131215f_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c9b5e131215f_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c9b5e131215f_5.office check_c9b5e131215f_5.remit = .yes :=
  seen_iff check_c9b5e131215f_5 e
example : tests check_c9b5e131215f_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处协助相关部门做好辖区内船舶污染物的监督管理工作。
分句明示机构与承办事项
-/
def check_490b523c692c_8 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "协助相关部门做好辖区内船舶污染物的监督管理工作", .responsible⟩
theorem rule_490b523c692c_8 (e : Evidence) :
    review check_490b523c692c_8 e = finding check_490b523c692c_8.role true ↔ e.sameCase = true ∧
    e.identity check_490b523c692c_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_490b523c692c_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_490b523c692c_8.office check_490b523c692c_8.remit = .yes :=
  seen_iff check_490b523c692c_8 e
example : tests check_490b523c692c_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
