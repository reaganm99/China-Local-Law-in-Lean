import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
原文节选
第五条（节选）　公园实行分级、分类管理。
制度运行与推行核对
-/
def check_136b1c01fea5_5 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "分级、分类管理"⟩
theorem rule_136b1c01fea5_5 (e : Evidence) :
    review check_136b1c01fea5_5 e = .matched ↔ confirmed check_136b1c01fea5_5 e :=
  matched_iff check_136b1c01fea5_5 e
example : tests check_136b1c01fea5_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第四条（节选）　市、县（市、区）生态环境主管部门对本行政区域内噪声的污染防治实施统一监督管理，
制度运行与推行核对
-/
def check_7ce56fcc2d7c_4 : Rule :=
  ⟨"市、县（市、区）生态环境主管部门对本行政区域内噪声的污染防治", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_7ce56fcc2d7c_4 (e : Evidence) :
    review check_7ce56fcc2d7c_4 e = .matched ↔ confirmed check_7ce56fcc2d7c_4 e :=
  matched_iff check_7ce56fcc2d7c_4 e
example : tests check_7ce56fcc2d7c_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
原文节选
第二十八条（节选）　地下管线信息实行动态管理。
制度运行与推行核对
-/
def check_42b2fb308f78_28 : Rule :=
  ⟨"地下管线信息", .stated, "", .operate, none, "动态管理"⟩
theorem rule_42b2fb308f78_28 (e : Evidence) :
    review check_42b2fb308f78_28 e = .matched ↔ confirmed check_42b2fb308f78_28 e :=
  matched_iff check_42b2fb308f78_28 e
example : tests check_42b2fb308f78_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十八条（节选）　居民生活用水实行阶梯水价制度。
制度运行与推行核对
-/
def check_148f56f02fb0_38 : Rule :=
  ⟨"居民生活用水", .stated, "", .operate, none, "阶梯水价制度"⟩
theorem rule_148f56f02fb0_38 (e : Evidence) :
    review check_148f56f02fb0_38 e = .matched ↔ confirmed check_148f56f02fb0_38 e :=
  matched_iff check_148f56f02fb0_38 e
example : tests check_148f56f02fb0_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十五条（节选）　本市对生活垃圾、餐厨垃圾、建筑垃圾实施分类管理。
制度运行与推行核对
-/
def check_0375b653bad7_25 : Rule :=
  ⟨"本市对生活垃圾、餐厨垃圾、建筑垃圾", .stated, "", .implement, none, "分类管理"⟩
theorem rule_0375b653bad7_25 (e : Evidence) :
    review check_0375b653bad7_25 e = .matched ↔ confirmed check_0375b653bad7_25 e :=
  matched_iff check_0375b653bad7_25 e
example : tests check_0375b653bad7_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第十五条（节选）　房地产开发项目实行资本金制度，
制度运行与推行核对
-/
def check_1b968d79ad37_15 : Rule :=
  ⟨"房地产开发项目", .stated, "", .operate, none, "资本金制度"⟩
theorem rule_1b968d79ad37_15 (e : Evidence) :
    review check_1b968d79ad37_15 e = .matched ↔ confirmed check_1b968d79ad37_15 e :=
  matched_iff check_1b968d79ad37_15 e
example : tests check_1b968d79ad37_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十二条（节选）　城市综合管廊实行有偿使用制度，
制度运行与推行核对
-/
def check_bf4c1a855f11_32 : Rule :=
  ⟨"城市综合管廊", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_bf4c1a855f11_32 (e : Evidence) :
    review check_bf4c1a855f11_32 e = .matched ↔ confirmed check_bf4c1a855f11_32 e :=
  matched_iff check_bf4c1a855f11_32 e
example : tests check_bf4c1a855f11_32 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十七条（节选）　本市行政区域内推行机动车辆身份电子标识制度。
制度运行与推行核对
-/
def check_92b08fe211a7_37 : Rule :=
  ⟨"本市行政区域内", .stated, "", .promote, none, "机动车辆身份电子标识制度"⟩
theorem rule_92b08fe211a7_37 (e : Evidence) :
    review check_92b08fe211a7_37 e = .matched ↔ confirmed check_92b08fe211a7_37 e :=
  matched_iff check_92b08fe211a7_37 e
example : tests check_92b08fe211a7_37 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第四十一条（节选）　物业管理服务实行项目经理人制度。
制度运行与推行核对
-/
def check_c722dd296872_41 : Rule :=
  ⟨"物业管理服务", .stated, "", .operate, none, "项目经理人制度"⟩
theorem rule_c722dd296872_41 (e : Evidence) :
    review check_c722dd296872_41 e = .matched ↔ confirmed check_c722dd296872_41 e :=
  matched_iff check_c722dd296872_41 e
example : tests check_c722dd296872_41 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
