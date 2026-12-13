import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第三十七条（节选）　本市建立儿童影响评价制度，
制度建设动作核对
-/
def check_d3c245e3de8e_37 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "儿童影响评价制度"⟩
theorem rule_d3c245e3de8e_37 (e : Evidence) :
    review check_d3c245e3de8e_37 e = .matched ↔ confirmed check_d3c245e3de8e_37 e :=
  matched_iff check_d3c245e3de8e_37 e
example : tests check_d3c245e3de8e_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《常州市儿童友好城市建设条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072a770123c27
原文节选
第四十条（节选）　本市建立儿童友好城市建设监测评估机制，
制度建设动作核对
-/
def check_d3c245e3de8e_40 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "儿童友好城市建设监测评估机制"⟩
theorem rule_d3c245e3de8e_40 (e : Evidence) :
    review check_d3c245e3de8e_40 e = .matched ↔ confirmed check_d3c245e3de8e_40 e :=
  matched_iff check_d3c245e3de8e_40 e
example : tests check_d3c245e3de8e_40 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第八条（节选）　本市实行分区域养犬管理制度，
制度运行与推行核对
-/
def check_c36c09a03563_8 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "分区域养犬管理制度"⟩
theorem rule_c36c09a03563_8 (e : Evidence) :
    review check_c36c09a03563_8 e = .matched ↔ confirmed check_c36c09a03563_8 e :=
  matched_iff check_c36c09a03563_8 e
example : tests check_c36c09a03563_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第三十三条（节选）　历史城区应当实行严格的交通管理，
制度运行与推行核对
-/
def check_b939f66f4944_33 : Rule :=
  ⟨"历史城区", .duty, "", .operate, none, "严格的交通管理"⟩
theorem rule_b939f66f4944_33 (e : Evidence) :
    review check_b939f66f4944_33 e = .matched ↔ confirmed check_b939f66f4944_33 e :=
  matched_iff check_b939f66f4944_33 e
example : tests check_b939f66f4944_33 =
    [.matched, .outside, .pending, .missing, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .missing, .matched, .matched] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第二十五条（节选）　城市公共绿地实行分级分类管理。
制度运行与推行核对
-/
def check_262b98132db9_25 : Rule :=
  ⟨"城市公共绿地", .stated, "", .operate, none, "分级分类管理"⟩
theorem rule_262b98132db9_25 (e : Evidence) :
    review check_262b98132db9_25 e = .matched ↔ confirmed check_262b98132db9_25 e :=
  matched_iff check_262b98132db9_25 e
example : tests check_262b98132db9_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第九条（节选）　天目湖保护实行保护区制度。
制度运行与推行核对
-/
def check_766cd8f4d8c7_9 : Rule :=
  ⟨"天目湖保护", .stated, "", .operate, none, "保护区制度"⟩
theorem rule_766cd8f4d8c7_9 (e : Evidence) :
    review check_766cd8f4d8c7_9 e = .matched ↔ confirmed check_766cd8f4d8c7_9 e :=
  matched_iff check_766cd8f4d8c7_9 e
example : tests check_766cd8f4d8c7_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《常州市新能源产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61bc1f965d58
原文节选
第八条（节选）　市工业和信息化主管部门会同有关部门建立和完善新能源城市评价体系，
制度建立和完善分项核对
-/
def check_5e1a84009411_8 : Rule :=
  ⟨"市工业和信息化主管部门会同有关部门", .stated, "", .establish, (some .improve), "新能源城市评价体系"⟩
theorem rule_5e1a84009411_8 (e : Evidence) :
    review check_5e1a84009411_8 e = .matched ↔ confirmed check_5e1a84009411_8 e :=
  matched_iff check_5e1a84009411_8 e
example : tests check_5e1a84009411_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .matched, .notMatched, .matched, .matched, .matched] := by rfl

/- 《常州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b30e71da18b9
原文节选
第二十一条（节选）　本市建立以企业为主体、市场为导向、产学研用深度融合的科技创新体系，
制度建设动作核对
-/
def check_b13862ed2e0b_21 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "以企业为主体、市场为导向、产学研用深度融合的科技创新体系"⟩
theorem rule_b13862ed2e0b_21 (e : Evidence) :
    review check_b13862ed2e0b_21 e = .matched ↔ confirmed check_b13862ed2e0b_21 e :=
  matched_iff check_b13862ed2e0b_21 e
example : tests check_b13862ed2e0b_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
