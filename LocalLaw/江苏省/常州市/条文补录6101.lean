import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第十三条（节选）　三星村遗址的保护对象包括遗址本体、可移动文物和历史环境，具体包括：（一）古墓葬、古代人类遗骸；（二）房址、壕沟、堤坝、祭台、窑址等遗迹；
列举前两项归类核对
-/
def check_2b711e4313dd_13 : Rule :=
  ⟨"三星村遗址的保护对象包括遗址本体、可移动文物和历史环境，具体包括", .member, "古墓葬、古代人类遗骸", "房址、壕沟、堤坝、祭台、窑址等遗迹"⟩
theorem rule_2b711e4313dd_13 (e : Evidence) (i : Position) :
    review check_2b711e4313dd_13 e i = .listed ↔
    e.applies check_2b711e4313dd_13 i (words check_2b711e4313dd_13 i) = .yes ∧
    e.fact check_2b711e4313dd_13 i (words check_2b711e4313dd_13 i) = .yes :=
  positive_iff check_2b711e4313dd_13 e i
example : tests check_2b711e4313dd_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二十九条（节选）　历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段所在地的镇人民政府和街道办事处，应当按照保护规划和下列要求履行保护责任：（一）保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性；（二）开展日常巡查，及时制止危害历史文化遗产的行为，并告知相关行政管理部门；
列举前两项分别核对
-/
def check_b939f66f4944_29 : Rule :=
  ⟨"历史文化街区、历史文化名镇、历史文化名村、中国传统村落和历史地段所在地的镇人民政府和街道办事处，应当按照保护规划和下列要求履行保护责任", .must, "保持保护范围内建筑物、构筑物的传统格局、历史风貌、特色装饰、空间尺度和历史环境要素的完整性", "开展日常巡查，及时制止危害历史文化遗产的行为，并告知相关行政管理部门"⟩
theorem rule_b939f66f4944_29 (e : Evidence) (i : Position) :
    review check_b939f66f4944_29 e i = .fulfilled ↔
    e.applies check_b939f66f4944_29 i (words check_b939f66f4944_29 i) = .yes ∧
    e.fact check_b939f66f4944_29 i (words check_b939f66f4944_29 i) = .yes :=
  positive_iff check_b939f66f4944_29 e i
example : tests check_b939f66f4944_29 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《常州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541387a98234a
原文节选
第三条（节选）　居家养老服务主要包括下列内容：（一）助餐、助浴、助洁、助行、助医、助急、日间照料、短期托养、代购代缴代办等服务；（二）健康管理、家庭照护、康复护理、安宁疗护等服务；
列举前两项归类核对
-/
def check_6849e1409f67_3 : Rule :=
  ⟨"居家养老服务主要包括下列内容", .member, "助餐、助浴、助洁、助行、助医、助急、日间照料、短期托养、代购代缴代办等服务", "健康管理、家庭照护、康复护理、安宁疗护等服务"⟩
theorem rule_6849e1409f67_3 (e : Evidence) (i : Position) :
    review check_6849e1409f67_3 e i = .listed ↔
    e.applies check_6849e1409f67_3 i (words check_6849e1409f67_3 i) = .yes ∧
    e.fact check_6849e1409f67_3 i (words check_6849e1409f67_3 i) = .yes :=
  positive_iff check_6849e1409f67_3 e i
example : tests check_6849e1409f67_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
