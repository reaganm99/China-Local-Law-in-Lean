import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
原文节选
第二十三条（节选）　在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业应当保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度。
应为事项正反记录核对
-/
def check_baf467034e26_23 : Rule :=
  ⟨"在室外温度不低于供热系统最低设计温度、建筑围护结构符合当时采暖设计规范标准和室内采暖系统正常运行条件下，供热企业", .duty, "保证采暖供热期内用户卧室、起居室的温度不低于十八摄氏度"⟩
theorem rule_baf467034e26_23 (e : Evidence) :
    (review check_baf467034e26_23 e = present check_baf467034e26_23.mode ↔ eligible check_baf467034e26_23 e ∧
      e.confirms check_baf467034e26_23.conduct = .yes ∧ e.refutes check_baf467034e26_23.conduct = .no) ∧
    (review check_baf467034e26_23 e = absent check_baf467034e26_23.mode ↔ eligible check_baf467034e26_23 e ∧
      e.confirms check_baf467034e26_23.conduct = .no ∧ e.refutes check_baf467034e26_23.conduct = .yes) ∧
    (review check_baf467034e26_23 e = .conflict ↔ eligible check_baf467034e26_23 e ∧
      e.confirms check_baf467034e26_23.conduct = .yes ∧ e.refutes check_baf467034e26_23.conduct = .yes) :=
  outcomes check_baf467034e26_23 e
example : tests check_baf467034e26_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障。
应为事项正反记录核对
-/
def check_deea71102baa_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为在中国式现代化进程中推进本市经济发展和社会建设提供法治保障"⟩
theorem rule_deea71102baa_4 (e : Evidence) :
    (review check_deea71102baa_4 e = present check_deea71102baa_4.mode ↔ eligible check_deea71102baa_4 e ∧
      e.confirms check_deea71102baa_4.conduct = .yes ∧ e.refutes check_deea71102baa_4.conduct = .no) ∧
    (review check_deea71102baa_4 e = absent check_deea71102baa_4.mode ↔ eligible check_deea71102baa_4 e ∧
      e.confirms check_deea71102baa_4.conduct = .no ∧ e.refutes check_deea71102baa_4.conduct = .yes) ∧
    (review check_deea71102baa_4 e = .conflict ↔ eligible check_deea71102baa_4 e ∧
      e.confirms check_deea71102baa_4.conduct = .yes ∧ e.refutes check_deea71102baa_4.conduct = .yes) :=
  outcomes check_deea71102baa_4 e
example : tests check_deea71102baa_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_deea71102baa_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_deea71102baa_8 (e : Evidence) :
    (review check_deea71102baa_8 e = present check_deea71102baa_8.mode ↔ eligible check_deea71102baa_8 e ∧
      e.confirms check_deea71102baa_8.conduct = .yes ∧ e.refutes check_deea71102baa_8.conduct = .no) ∧
    (review check_deea71102baa_8 e = absent check_deea71102baa_8.mode ↔ eligible check_deea71102baa_8 e ∧
      e.confirms check_deea71102baa_8.conduct = .no ∧ e.refutes check_deea71102baa_8.conduct = .yes) ∧
    (review check_deea71102baa_8 e = .conflict ↔ eligible check_deea71102baa_8 e ∧
      e.confirms check_deea71102baa_8.conduct = .yes ∧ e.refutes check_deea71102baa_8.conduct = .yes) :=
  outcomes check_deea71102baa_8 e
example : tests check_deea71102baa_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第十八条（节选）　绿道建设应当依托原有的地形、地貌、水体、植被和历史文化遗址等自然资源和人文特色，串联城乡游憩、休闲等绿色开敞空间，打造以游憩、健身为主，兼具市民、游客绿色出行的功能廊道。
应为事项正反记录核对
-/
def check_b2c5ca888163_18 : Rule :=
  ⟨"绿道建设", .duty, "依托原有的地形、地貌、水体、植被和历史文化遗址等自然资源和人文特色，串联城乡游憩、休闲等绿色开敞空间，打造以游憩、健身为主，兼具市民、游客绿色出行的功能廊道"⟩
theorem rule_b2c5ca888163_18 (e : Evidence) :
    (review check_b2c5ca888163_18 e = present check_b2c5ca888163_18.mode ↔ eligible check_b2c5ca888163_18 e ∧
      e.confirms check_b2c5ca888163_18.conduct = .yes ∧ e.refutes check_b2c5ca888163_18.conduct = .no) ∧
    (review check_b2c5ca888163_18 e = absent check_b2c5ca888163_18.mode ↔ eligible check_b2c5ca888163_18 e ∧
      e.confirms check_b2c5ca888163_18.conduct = .no ∧ e.refutes check_b2c5ca888163_18.conduct = .yes) ∧
    (review check_b2c5ca888163_18 e = .conflict ↔ eligible check_b2c5ca888163_18 e ∧
      e.confirms check_b2c5ca888163_18.conduct = .yes ∧ e.refutes check_b2c5ca888163_18.conduct = .yes) :=
  outcomes check_b2c5ca888163_18 e
example : tests check_b2c5ca888163_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二十四条（节选）　暂时不能开工的建设用地，建设单位应当对裸露地面进行覆盖。
应为事项正反记录核对
-/
def check_b2c5ca888163_24 : Rule :=
  ⟨"暂时不能开工的建设用地，建设单位", .duty, "对裸露地面进行覆盖"⟩
theorem rule_b2c5ca888163_24 (e : Evidence) :
    (review check_b2c5ca888163_24 e = present check_b2c5ca888163_24.mode ↔ eligible check_b2c5ca888163_24 e ∧
      e.confirms check_b2c5ca888163_24.conduct = .yes ∧ e.refutes check_b2c5ca888163_24.conduct = .no) ∧
    (review check_b2c5ca888163_24 e = absent check_b2c5ca888163_24.mode ↔ eligible check_b2c5ca888163_24 e ∧
      e.confirms check_b2c5ca888163_24.conduct = .no ∧ e.refutes check_b2c5ca888163_24.conduct = .yes) ∧
    (review check_b2c5ca888163_24 e = .conflict ↔ eligible check_b2c5ca888163_24 e ∧
      e.confirms check_b2c5ca888163_24.conduct = .yes ∧ e.refutes check_b2c5ca888163_24.conduct = .yes) :=
  outcomes check_b2c5ca888163_24 e
example : tests check_b2c5ca888163_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
原文节选
第二十二条（节选）　从事服装干洗和机动车维修等服务活动的经营者，应当按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，逐步淘汰开启式干洗机，防止影响周边环境。
应为事项正反记录核对
-/
def check_0e8a7e200f7a_22 : Rule :=
  ⟨"从事服装干洗和机动车维修等服务活动的经营者，", .duty, "按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，逐步淘汰开启式干洗机，防止影响周边环境"⟩
theorem rule_0e8a7e200f7a_22 (e : Evidence) :
    (review check_0e8a7e200f7a_22 e = present check_0e8a7e200f7a_22.mode ↔ eligible check_0e8a7e200f7a_22 e ∧
      e.confirms check_0e8a7e200f7a_22.conduct = .yes ∧ e.refutes check_0e8a7e200f7a_22.conduct = .no) ∧
    (review check_0e8a7e200f7a_22 e = absent check_0e8a7e200f7a_22.mode ↔ eligible check_0e8a7e200f7a_22 e ∧
      e.confirms check_0e8a7e200f7a_22.conduct = .no ∧ e.refutes check_0e8a7e200f7a_22.conduct = .yes) ∧
    (review check_0e8a7e200f7a_22 e = .conflict ↔ eligible check_0e8a7e200f7a_22 e ∧
      e.confirms check_0e8a7e200f7a_22.conduct = .yes ∧ e.refutes check_0e8a7e200f7a_22.conduct = .yes) :=
  outcomes check_0e8a7e200f7a_22 e
example : tests check_0e8a7e200f7a_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
原文节选
第四条（节选）　汶阳田保护应当坚持统筹规划、因地制宜、用养结合、生态优先、综合施策、量质并重的原则，建立健全政府主导、部门协同、农业生产经营者实施、社会参与的保护机制，实现汶阳田高质量保护与可持续利用的有机统一。
应为事项正反记录核对
-/
def check_cc68abffa4dd_4 : Rule :=
  ⟨"汶阳田保护", .duty, "坚持统筹规划、因地制宜、用养结合、生态优先、综合施策、量质并重的原则，建立健全政府主导、部门协同、农业生产经营者实施、社会参与的保护机制，实现汶阳田高质量保护与可持续利用的有机统一"⟩
theorem rule_cc68abffa4dd_4 (e : Evidence) :
    (review check_cc68abffa4dd_4 e = present check_cc68abffa4dd_4.mode ↔ eligible check_cc68abffa4dd_4 e ∧
      e.confirms check_cc68abffa4dd_4.conduct = .yes ∧ e.refutes check_cc68abffa4dd_4.conduct = .no) ∧
    (review check_cc68abffa4dd_4 e = absent check_cc68abffa4dd_4.mode ↔ eligible check_cc68abffa4dd_4 e ∧
      e.confirms check_cc68abffa4dd_4.conduct = .no ∧ e.refutes check_cc68abffa4dd_4.conduct = .yes) ∧
    (review check_cc68abffa4dd_4 e = .conflict ↔ eligible check_cc68abffa4dd_4 e ∧
      e.confirms check_cc68abffa4dd_4.conduct = .yes ∧ e.refutes check_cc68abffa4dd_4.conduct = .yes) :=
  outcomes check_cc68abffa4dd_4 e
example : tests check_cc68abffa4dd_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
原文节选
第十三条（节选）　环境卫生主管部门应当建立和畅通生活垃圾分类管理投诉举报平台，向社会公布投诉举报方式，依法受理、调查、处理投诉举报事项，并及时将处理结果告知投诉人或者举报人。
应为事项正反记录核对
-/
def check_0b36fc171dda_13 : Rule :=
  ⟨"环境卫生主管部门", .duty, "建立和畅通生活垃圾分类管理投诉举报平台，向社会公布投诉举报方式，依法受理、调查、处理投诉举报事项，并及时将处理结果告知投诉人或者举报人"⟩
theorem rule_0b36fc171dda_13 (e : Evidence) :
    (review check_0b36fc171dda_13 e = present check_0b36fc171dda_13.mode ↔ eligible check_0b36fc171dda_13 e ∧
      e.confirms check_0b36fc171dda_13.conduct = .yes ∧ e.refutes check_0b36fc171dda_13.conduct = .no) ∧
    (review check_0b36fc171dda_13 e = absent check_0b36fc171dda_13.mode ↔ eligible check_0b36fc171dda_13 e ∧
      e.confirms check_0b36fc171dda_13.conduct = .no ∧ e.refutes check_0b36fc171dda_13.conduct = .yes) ∧
    (review check_0b36fc171dda_13 e = .conflict ↔ eligible check_0b36fc171dda_13 e ∧
      e.confirms check_0b36fc171dda_13.conduct = .yes ∧ e.refutes check_0b36fc171dda_13.conduct = .yes) :=
  outcomes check_0b36fc171dda_13 e
example : tests check_0b36fc171dda_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
