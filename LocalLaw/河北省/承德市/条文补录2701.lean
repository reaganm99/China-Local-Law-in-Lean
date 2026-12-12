import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十一条（节选）　自然资源和规划主管部门编制土地储备、年度供应计划时，应当根据土壤环境质量状况，土壤污染风险管控、修复工程实施进度，
遵照依据核对
-/
def check_4d5eaad957ba_21 : Rule := ⟨"自然资源和规划主管部门编制土地储备、年度供应计划时，", .source, "根据", "土壤环境质量状况", "土壤污染风险管控、修复工程实施进度"⟩
theorem rule_4d5eaad957ba_21 (e : Evidence) :
    review check_4d5eaad957ba_21 e = .met ↔ fulfilled check_4d5eaad957ba_21 e :=
  met_iff check_4d5eaad957ba_21 e
example : tests check_4d5eaad957ba_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十八条（节选）　市、县（市、区）人民政府应当依照城市总体规划编制城市环境卫生专项规划，
遵照依据核对
-/
def check_08bf0beaa2b4_18 : Rule := ⟨"市、县（市、区）人民政府", .source, "依照", "城市总体规划", "编制城市环境卫生专项规划"⟩
theorem rule_08bf0beaa2b4_18 (e : Evidence) :
    review check_08bf0beaa2b4_18 e = .met ↔ fulfilled check_08bf0beaa2b4_18 e :=
  met_iff check_08bf0beaa2b4_18 e
example : tests check_08bf0beaa2b4_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第九条（节选）　市、县级人民政府应当按照国家规定，对在基层矛盾纠纷排查化解工作中成绩突出的组织和个人予以表彰奖励。
遵照依据核对
-/
def check_c6a337a87b6d_9 : Rule := ⟨"市、县级人民政府", .source, "按照", "国家规定", "对在基层矛盾纠纷排查化解工作中成绩突出的组织和个人予以表彰奖励"⟩
theorem rule_c6a337a87b6d_9 (e : Evidence) :
    review check_c6a337a87b6d_9 e = .met ↔ fulfilled check_c6a337a87b6d_9 e :=
  met_iff check_c6a337a87b6d_9 e
example : tests check_c6a337a87b6d_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第二十条（节选）　工业遗产保护责任人对非物质工业遗产应当采用文字、绘图、拍照、录音、录像等措施进行保护。
明示途径核对
-/
def check_0e2179c0ff4c_20 : Rule := ⟨"工业遗产保护责任人对非物质工业遗产", .means, "采用", "文字、绘图、拍照、录音、录像等措施", "进行保护"⟩
theorem rule_0e2179c0ff4c_20 (e : Evidence) :
    review check_0e2179c0ff4c_20 e = .met ↔ fulfilled check_0e2179c0ff4c_20 e :=
  met_iff check_0e2179c0ff4c_20 e
example : tests check_0e2179c0ff4c_20 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第二十条（节选）　建立定期巡查制度，各级林长、河湖长应当按照相关规定，对责任区内的林草资源保护、河湖管理保护等情况，
遵照依据核对
-/
def check_b1d9a93b99b6_20 : Rule := ⟨"建立定期巡查制度，各级林长、河湖长", .source, "按照", "相关规定", "对责任区内的林草资源保护、河湖管理保护等情况"⟩
theorem rule_b1d9a93b99b6_20 (e : Evidence) :
    review check_b1d9a93b99b6_20 e = .met ↔ fulfilled check_b1d9a93b99b6_20 e :=
  met_iff check_b1d9a93b99b6_20 e
example : tests check_b1d9a93b99b6_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十六条（节选）　从事地下勘探、采矿、建设项目及地下空间开发利用等实施的工程降排水，应当采取措施，充分利用，
明示途径核对
-/
def check_29d50d881d55_16 : Rule := ⟨"从事地下勘探、采矿、建设项目及地下空间开发利用等实施的工程降排水，", .means, "采取", "措施", "充分利用"⟩
theorem rule_29d50d881d55_16 (e : Evidence) :
    review check_29d50d881d55_16 e = .met ↔ fulfilled check_29d50d881d55_16 e :=
  met_iff check_29d50d881d55_16 e
example : tests check_29d50d881d55_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《承德市水源涵养功能区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6888252401689754b7910160
原文节选
第十八条（节选）　市、县级人民政府应当采取有效措施，确保河流交界断面地表水环境质量不低于国家和省规定的标准。
明示途径核对
-/
def check_29d50d881d55_18 : Rule := ⟨"市、县级人民政府", .means, "采取", "有效措施", "确保河流交界断面地表水环境质量不低于国家和省规定的标准"⟩
theorem rule_29d50d881d55_18 (e : Evidence) :
    review check_29d50d881d55_18 e = .met ↔ fulfilled check_29d50d881d55_18 e :=
  met_iff check_29d50d881d55_18 e
example : tests check_29d50d881d55_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
