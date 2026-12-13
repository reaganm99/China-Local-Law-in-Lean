import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十条（节选）　公共资源交易实行目录管理。
制度运行与推行核对
-/
def check_8d9ba4f5e1fb_10 : Rule :=
  ⟨"公共资源交易", .stated, "", .operate, none, "目录管理"⟩
theorem rule_8d9ba4f5e1fb_10 (e : Evidence) :
    review check_8d9ba4f5e1fb_10 e = .matched ↔ confirmed check_8d9ba4f5e1fb_10 e :=
  matched_iff check_8d9ba4f5e1fb_10 e
example : tests check_8d9ba4f5e1fb_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十五条（节选）　公共资源交易实行统一进场交易和结算、统一发布信息、统一竞得规则、统一监督管理。
制度运行与推行核对
-/
def check_8d9ba4f5e1fb_15 : Rule :=
  ⟨"公共资源交易", .stated, "", .operate, none, "统一进场交易和结算、统一发布信息、统一竞得规则、统一监督管理"⟩
theorem rule_8d9ba4f5e1fb_15 (e : Evidence) :
    review check_8d9ba4f5e1fb_15 e = .matched ↔ confirmed check_8d9ba4f5e1fb_15 e :=
  matched_iff check_8d9ba4f5e1fb_15 e
example : tests check_8d9ba4f5e1fb_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第六条（节选）　本市实行古树分级保护制度。
制度运行与推行核对
-/
def check_982f50e8f9d3_6 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "古树分级保护制度"⟩
theorem rule_982f50e8f9d3_6 (e : Evidence) :
    review check_982f50e8f9d3_6 e = .matched ↔ confirmed check_982f50e8f9d3_6 e :=
  matched_iff check_982f50e8f9d3_6 e
example : tests check_982f50e8f9d3_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f91b561006
原文节选
第七条（节选）　对主要大气污染物排放实行许可证制度。
制度运行与推行核对
-/
def check_efcd18cdaea5_7 : Rule :=
  ⟨"对主要大气污染物排放", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_efcd18cdaea5_7 (e : Evidence) :
    review check_efcd18cdaea5_7 e = .matched ↔ confirmed check_efcd18cdaea5_7 e :=
  matched_iff check_efcd18cdaea5_7 e
example : tests check_efcd18cdaea5_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十五条（节选）　城市管理部门对城市生活垃圾和建筑垃圾实行统一管理，
制度运行与推行核对
-/
def check_de04d8fbddfd_35 : Rule :=
  ⟨"城市管理部门对城市生活垃圾和建筑垃圾", .stated, "", .operate, none, "统一管理"⟩
theorem rule_de04d8fbddfd_35 (e : Evidence) :
    review check_de04d8fbddfd_35 e = .matched ↔ confirmed check_de04d8fbddfd_35 e :=
  matched_iff check_de04d8fbddfd_35 e
example : tests check_de04d8fbddfd_35 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第六条（节选）　市政工程项目实行招标、投标和监理制度。
制度运行与推行核对
-/
def check_bf2c6b460b4e_6 : Rule :=
  ⟨"市政工程项目", .stated, "", .operate, none, "招标、投标和监理制度"⟩
theorem rule_bf2c6b460b4e_6 (e : Evidence) :
    review check_bf2c6b460b4e_6 e = .matched ↔ confirmed check_bf2c6b460b4e_6 e :=
  matched_iff check_bf2c6b460b4e_6 e
example : tests check_bf2c6b460b4e_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第五条（节选）　市、县（市）区生态环境主管部门对本辖区内水环境保护实施统一监督管理。
制度运行与推行核对
-/
def check_9dc5c5065217_5 : Rule :=
  ⟨"市、县（市）区生态环境主管部门对本辖区内水环境保护", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_9dc5c5065217_5 (e : Evidence) :
    review check_9dc5c5065217_5 e = .matched ↔ confirmed check_9dc5c5065217_5 e :=
  matched_iff check_9dc5c5065217_5 e
example : tests check_9dc5c5065217_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三条（节选）　市、县（市）区水行政主管部门对水资源依法实行取水许可制度和有偿使用制度。
制度运行与推行核对
-/
def check_c6737056e579_3 : Rule :=
  ⟨"市、县（市）区水行政主管部门对水资源", .stated, "依法", .operate, none, "取水许可制度和有偿使用制度"⟩
theorem rule_c6737056e579_3 (e : Evidence) :
    review check_c6737056e579_3 e = .matched ↔ confirmed check_c6737056e579_3 e :=
  matched_iff check_c6737056e579_3 e
example : tests check_c6737056e579_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第十五条（节选）　管道燃气依法实行特许经营制度。
制度运行与推行核对
-/
def check_4025f028eb97_15 : Rule :=
  ⟨"管道燃气", .stated, "依法", .operate, none, "特许经营制度"⟩
theorem rule_4025f028eb97_15 (e : Evidence) :
    review check_4025f028eb97_15 e = .matched ↔ confirmed check_4025f028eb97_15 e :=
  matched_iff check_4025f028eb97_15 e
example : tests check_4025f028eb97_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement
