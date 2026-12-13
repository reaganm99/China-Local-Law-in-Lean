import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《杭州城市大脑赋能城市治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176937e0e2b16b7
原文节选
第二十二条（节选）　本市建立行政机关、司法机关、市场主体等多方参与的社会信用激励和惩戒机制，
制度建设动作核对
-/
def check_83e7f351f0e9_22 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "行政机关、司法机关、市场主体等多方参与的社会信用激励和惩戒机制"⟩
theorem rule_83e7f351f0e9_22 (e : Evidence) :
    review check_83e7f351f0e9_22 e = .matched ↔ confirmed check_83e7f351f0e9_22 e :=
  matched_iff check_83e7f351f0e9_22 e
example : tests check_83e7f351f0e9_22 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第五条（节选）　大走廊管委会建立大走廊内跨区域迁移协调机制，
制度建设动作核对
-/
def check_22c08332ab1d_5 : Rule :=
  ⟨"大走廊管委会", .stated, "", .establish, none, "大走廊内跨区域迁移协调机制"⟩
theorem rule_22c08332ab1d_5 (e : Evidence) :
    review check_22c08332ab1d_5 e = .matched ↔ confirmed check_22c08332ab1d_5 e :=
  matched_iff check_22c08332ab1d_5 e
example : tests check_22c08332ab1d_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第六条（节选）　市人民政府建立会展业发展领导协调机制，
制度建设动作核对
-/
def check_4334ea68a10f_6 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "会展业发展领导协调机制"⟩
theorem rule_4334ea68a10f_6 (e : Evidence) :
    review check_4334ea68a10f_6 e = .matched ↔ confirmed check_4334ea68a10f_6 e :=
  matched_iff check_4334ea68a10f_6 e
example : tests check_4334ea68a10f_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十一条（节选）　市人民政府建立城市国际化专家咨询机制，
制度建设动作核对
-/
def check_b7fbb9fe4361_51 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "城市国际化专家咨询机制"⟩
theorem rule_b7fbb9fe4361_51 (e : Evidence) :
    review check_b7fbb9fe4361_51 e = .matched ↔ confirmed check_b7fbb9fe4361_51 e :=
  matched_iff check_b7fbb9fe4361_51 e
example : tests check_b7fbb9fe4361_51 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第三十六条（节选）　对城市污水集中处理实行特许经营制度。
制度运行与推行核对
-/
def check_8afb9d0ad596_36 : Rule :=
  ⟨"对城市污水集中处理", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_8afb9d0ad596_36 (e : Evidence) :
    review check_8afb9d0ad596_36 e = .matched ↔ confirmed check_8afb9d0ad596_36 e :=
  matched_iff check_8afb9d0ad596_36 e
example : tests check_8afb9d0ad596_36 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文节选
第十二条（节选）　本市实施建筑垃圾源头减量和分类利用目标管理制度。
制度运行与推行核对
-/
def check_e93747391600_12 : Rule :=
  ⟨"本市", .stated, "", .implement, none, "建筑垃圾源头减量和分类利用目标管理制度"⟩
theorem rule_e93747391600_12 (e : Evidence) :
    review check_e93747391600_12 e = .matched ↔ confirmed check_e93747391600_12 e :=
  matched_iff check_e93747391600_12 e
example : tests check_e93747391600_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十五条（节选）　市人民政府建立专家咨询机制，
制度建设动作核对
-/
def check_eb661f87f076_35 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "专家咨询机制"⟩
theorem rule_eb661f87f076_35 (e : Evidence) :
    review check_eb661f87f076_35 e = .matched ↔ confirmed check_eb661f87f076_35 e :=
  matched_iff check_eb661f87f076_35 e
example : tests check_eb661f87f076_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第七条（节选）　城市河道实行名录管理制度。
制度运行与推行核对
-/
def check_71edcb100373_7 : Rule :=
  ⟨"城市河道", .stated, "", .operate, none, "名录管理制度"⟩
theorem rule_71edcb100373_7 (e : Evidence) :
    review check_71edcb100373_7 e = .matched ↔ confirmed check_71edcb100373_7 e :=
  matched_iff check_71edcb100373_7 e
example : tests check_71edcb100373_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第三十四条（节选）　市人民政府建立淳安飞地（异地发展建设用地）协调与共享推进机制。
制度建设动作核对
-/
def check_a1529ebaba4b_34 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "淳安飞地（异地发展建设用地）协调与共享推进机制"⟩
theorem rule_a1529ebaba4b_34 (e : Evidence) :
    review check_a1529ebaba4b_34 e = .matched ↔ confirmed check_a1529ebaba4b_34 e :=
  matched_iff check_a1529ebaba4b_34 e
example : tests check_a1529ebaba4b_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十九条（节选）　本市建立环境健康调查、监测和风险评估制度，
制度建设动作核对
-/
def check_f0b4232fc984_59 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "环境健康调查、监测和风险评估制度"⟩
theorem rule_f0b4232fc984_59 (e : Evidence) :
    review check_f0b4232fc984_59 e = .matched ↔ confirmed check_f0b4232fc984_59 e :=
  matched_iff check_f0b4232fc984_59 e
example : tests check_f0b4232fc984_59 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第四十九条（节选）　本市实行生活垃圾跨区域处理环境改善补偿制度。
制度运行与推行核对
-/
def check_29d522835563_49 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "生活垃圾跨区域处理环境改善补偿制度"⟩
theorem rule_29d522835563_49 (e : Evidence) :
    review check_29d522835563_49 e = .matched ↔ confirmed check_29d522835563_49 e :=
  matched_iff check_29d522835563_49 e
example : tests check_29d522835563_49 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第十九条（节选）　本市建立健全区域间矛盾纠纷联合预防和多元化解机制，
制度建立和完善分项核对
-/
def check_903ecd00d8eb_19 : Rule :=
  ⟨"本市", .stated, "", .establish, (some .strengthen), "区域间矛盾纠纷联合预防和多元化解机制"⟩
theorem rule_903ecd00d8eb_19 (e : Evidence) :
    review check_903ecd00d8eb_19 e = .matched ↔ confirmed check_903ecd00d8eb_19 e :=
  matched_iff check_903ecd00d8eb_19 e
example : tests check_903ecd00d8eb_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第八条（节选）　市知识产权主管部门会同科技、财政等部门建立财政资助科研项目形成专利的声明制度。
制度建设动作核对
-/
def check_4b9eec68d12d_8 : Rule :=
  ⟨"市知识产权主管部门会同科技、财政等部门", .stated, "", .establish, none, "财政资助科研项目形成专利的声明制度"⟩
theorem rule_4b9eec68d12d_8 (e : Evidence) :
    review check_4b9eec68d12d_8 e = .matched ↔ confirmed check_4b9eec68d12d_8 e :=
  matched_iff check_4b9eec68d12d_8 e
example : tests check_4b9eec68d12d_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文节选
第十八条（节选）　本市建立行政保护与司法保护、行政监管与行业自律、企业自治与社会监督相结合的知识产权保护体系。
制度建设动作核对
-/
def check_4b9eec68d12d_18 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "行政保护与司法保护、行政监管与行业自律、企业自治与社会监督相结合的知识产权保护体系"⟩
theorem rule_4b9eec68d12d_18 (e : Evidence) :
    review check_4b9eec68d12d_18 e = .matched ↔ confirmed check_4b9eec68d12d_18 e :=
  matched_iff check_4b9eec68d12d_18 e
example : tests check_4b9eec68d12d_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第七条（节选）　本市建立政务诚信监测治理体系，
制度建设动作核对
-/
def check_0c87d3256e78_7 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "政务诚信监测治理体系"⟩
theorem rule_0c87d3256e78_7 (e : Evidence) :
    review check_0c87d3256e78_7 e = .matched ↔ confirmed check_0c87d3256e78_7 e :=
  matched_iff check_0c87d3256e78_7 e
example : tests check_0c87d3256e78_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十一条（节选）　公共信用信息实行目录制管理。
制度运行与推行核对
-/
def check_0c87d3256e78_11 : Rule :=
  ⟨"公共信用信息", .stated, "", .operate, none, "目录制管理"⟩
theorem rule_0c87d3256e78_11 (e : Evidence) :
    review check_0c87d3256e78_11 e = .matched ↔ confirmed check_0c87d3256e78_11 e :=
  matched_iff check_0c87d3256e78_11 e
example : tests check_0c87d3256e78_11 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第十八条（节选）　市和区、县（市）人民政府及其有关部门建立以信用为基础的监管机制，
制度建设动作核对
-/
def check_0c87d3256e78_18 : Rule :=
  ⟨"市和区、县（市）人民政府及其有关部门", .stated, "", .establish, none, "以信用为基础的监管机制"⟩
theorem rule_0c87d3256e78_18 (e : Evidence) :
    review check_0c87d3256e78_18 e = .matched ↔ confirmed check_0c87d3256e78_18 e :=
  matched_iff check_0c87d3256e78_18 e
example : tests check_0c87d3256e78_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第四十七条（节选）　本市建立道路交通事故快速处理机制，
制度建设动作核对
-/
def check_77762c64847f_47 : Rule :=
  ⟨"本市", .stated, "", .establish, none, "道路交通事故快速处理机制"⟩
theorem rule_77762c64847f_47 (e : Evidence) :
    review check_77762c64847f_47 e = .matched ↔ confirmed check_77762c64847f_47 e :=
  matched_iff check_77762c64847f_47 e
example : tests check_77762c64847f_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
