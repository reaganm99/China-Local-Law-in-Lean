import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《濮阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f9c6f33290
原文节选
第十一条（节选）　经批准公布的中小学校、幼儿园布局规划，任何单位或者个人不得擅自变更。
禁止事项正反记录核对
-/
def check_27540e950a77_11 : Rule :=
  ⟨"经批准公布的中小学校、幼儿园布局规划，任何单位或者个人", .ban, "擅自变更"⟩
theorem rule_27540e950a77_11 (e : Evidence) :
    (review check_27540e950a77_11 e = present check_27540e950a77_11.mode ↔ eligible check_27540e950a77_11 e ∧
      e.confirms check_27540e950a77_11.conduct = .yes ∧ e.refutes check_27540e950a77_11.conduct = .no) ∧
    (review check_27540e950a77_11 e = absent check_27540e950a77_11.mode ↔ eligible check_27540e950a77_11 e ∧
      e.confirms check_27540e950a77_11.conduct = .no ∧ e.refutes check_27540e950a77_11.conduct = .yes) ∧
    (review check_27540e950a77_11 e = .conflict ↔ eligible check_27540e950a77_11 e ∧
      e.confirms check_27540e950a77_11.conduct = .yes ∧ e.refutes check_27540e950a77_11.conduct = .yes) :=
  outcomes check_27540e950a77_11 e
example : tests check_27540e950a77_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二十二条（节选）　市、卫河流域县人民政府应当会同卫河河务部门综合考虑卫河流域水资源条件、生态环境状况和经济社会发展需要，科学论证、规划和建设卫河干支流蓄水、节水、调水等水资源配置工程，加快构建水网体系，优化水资源配置。
应为事项正反记录核对
-/
def check_ade3587b5d82_22 : Rule :=
  ⟨"市、卫河流域县人民政府", .duty, "会同卫河河务部门综合考虑卫河流域水资源条件、生态环境状况和经济社会发展需要，科学论证、规划和建设卫河干支流蓄水、节水、调水等水资源配置工程，加快构建水网体系，优化水资源配置"⟩
theorem rule_ade3587b5d82_22 (e : Evidence) :
    (review check_ade3587b5d82_22 e = present check_ade3587b5d82_22.mode ↔ eligible check_ade3587b5d82_22 e ∧
      e.confirms check_ade3587b5d82_22.conduct = .yes ∧ e.refutes check_ade3587b5d82_22.conduct = .no) ∧
    (review check_ade3587b5d82_22 e = absent check_ade3587b5d82_22.mode ↔ eligible check_ade3587b5d82_22 e ∧
      e.confirms check_ade3587b5d82_22.conduct = .no ∧ e.refutes check_ade3587b5d82_22.conduct = .yes) ∧
    (review check_ade3587b5d82_22 e = .conflict ↔ eligible check_ade3587b5d82_22 e ∧
      e.confirms check_ade3587b5d82_22.conduct = .yes ∧ e.refutes check_ade3587b5d82_22.conduct = .yes) :=
  outcomes check_ade3587b5d82_22 e
example : tests check_ade3587b5d82_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第三十六条（节选）　市、卫河流域县人民政府及其有关部门应当发掘、整理、合理开发利用文化遗产，加强历史文化名镇名村、传统村落、不可移动文物、农耕文化、地名文化遗产保护。
应为事项正反记录核对
-/
def check_ade3587b5d82_36 : Rule :=
  ⟨"市、卫河流域县人民政府及其有关部门", .duty, "发掘、整理、合理开发利用文化遗产，加强历史文化名镇名村、传统村落、不可移动文物、农耕文化、地名文化遗产保护"⟩
theorem rule_ade3587b5d82_36 (e : Evidence) :
    (review check_ade3587b5d82_36 e = present check_ade3587b5d82_36.mode ↔ eligible check_ade3587b5d82_36 e ∧
      e.confirms check_ade3587b5d82_36.conduct = .yes ∧ e.refutes check_ade3587b5d82_36.conduct = .no) ∧
    (review check_ade3587b5d82_36 e = absent check_ade3587b5d82_36.mode ↔ eligible check_ade3587b5d82_36 e ∧
      e.confirms check_ade3587b5d82_36.conduct = .no ∧ e.refutes check_ade3587b5d82_36.conduct = .yes) ∧
    (review check_ade3587b5d82_36 e = .conflict ↔ eligible check_ade3587b5d82_36 e ∧
      e.confirms check_ade3587b5d82_36.conduct = .yes ∧ e.refutes check_ade3587b5d82_36.conduct = .yes) :=
  outcomes check_ade3587b5d82_36 e
example : tests check_ade3587b5d82_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十条（节选）　市、县、区人民政府住房城乡建设主管部门应当会同文物主管部门定期组织开展历史建筑普查工作。
应为事项正反记录核对
-/
def check_453af2a7422d_10 : Rule :=
  ⟨"市、县、区人民政府住房城乡建设主管部门", .duty, "会同文物主管部门定期组织开展历史建筑普查工作"⟩
theorem rule_453af2a7422d_10 (e : Evidence) :
    (review check_453af2a7422d_10 e = present check_453af2a7422d_10.mode ↔ eligible check_453af2a7422d_10 e ∧
      e.confirms check_453af2a7422d_10.conduct = .yes ∧ e.refutes check_453af2a7422d_10.conduct = .no) ∧
    (review check_453af2a7422d_10 e = absent check_453af2a7422d_10.mode ↔ eligible check_453af2a7422d_10 e ∧
      e.confirms check_453af2a7422d_10.conduct = .no ∧ e.refutes check_453af2a7422d_10.conduct = .yes) ∧
    (review check_453af2a7422d_10 e = .conflict ↔ eligible check_453af2a7422d_10 e ∧
      e.confirms check_453af2a7422d_10.conduct = .yes ∧ e.refutes check_453af2a7422d_10.conduct = .yes) :=
  outcomes check_453af2a7422d_10 e
example : tests check_453af2a7422d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e17a07f4b3a
原文节选
第十三条（节选）　历史建筑保护应当按照修旧如旧、最小干预的要求，根据其价值以及存续年份、完好程度等不同情况，分类采取相应保护措施，还原历史建筑原貌。
应为事项正反记录核对
-/
def check_453af2a7422d_13 : Rule :=
  ⟨"历史建筑保护", .duty, "按照修旧如旧、最小干预的要求，根据其价值以及存续年份、完好程度等不同情况，分类采取相应保护措施，还原历史建筑原貌"⟩
theorem rule_453af2a7422d_13 (e : Evidence) :
    (review check_453af2a7422d_13 e = present check_453af2a7422d_13.mode ↔ eligible check_453af2a7422d_13 e ∧
      e.confirms check_453af2a7422d_13.conduct = .yes ∧ e.refutes check_453af2a7422d_13.conduct = .no) ∧
    (review check_453af2a7422d_13 e = absent check_453af2a7422d_13.mode ↔ eligible check_453af2a7422d_13 e ∧
      e.confirms check_453af2a7422d_13.conduct = .no ∧ e.refutes check_453af2a7422d_13.conduct = .yes) ∧
    (review check_453af2a7422d_13 e = .conflict ↔ eligible check_453af2a7422d_13 e ∧
      e.confirms check_453af2a7422d_13.conduct = .yes ∧ e.refutes check_453af2a7422d_13.conduct = .yes) :=
  outcomes check_453af2a7422d_13 e
example : tests check_453af2a7422d_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六条（节选）　地方立法应当从实际出发，突出地方特色，解决实际问题。
应为事项正反记录核对
-/
def check_8197d3d17f94_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，突出地方特色，解决实际问题"⟩
theorem rule_8197d3d17f94_6 (e : Evidence) :
    (review check_8197d3d17f94_6 e = present check_8197d3d17f94_6.mode ↔ eligible check_8197d3d17f94_6 e ∧
      e.confirms check_8197d3d17f94_6.conduct = .yes ∧ e.refutes check_8197d3d17f94_6.conduct = .no) ∧
    (review check_8197d3d17f94_6 e = absent check_8197d3d17f94_6.mode ↔ eligible check_8197d3d17f94_6 e ∧
      e.confirms check_8197d3d17f94_6.conduct = .no ∧ e.refutes check_8197d3d17f94_6.conduct = .yes) ∧
    (review check_8197d3d17f94_6 e = .conflict ↔ eligible check_8197d3d17f94_6 e ∧
      e.confirms check_8197d3d17f94_6.conduct = .yes ∧ e.refutes check_8197d3d17f94_6.conduct = .yes) :=
  outcomes check_8197d3d17f94_6 e
example : tests check_8197d3d17f94_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第六十四条（节选）　地方性法规部分条文被修改后，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_8197d3d17f94_64 : Rule :=
  ⟨"地方性法规部分条文被修改后，", .duty, "公布新的地方性法规文本"⟩
theorem rule_8197d3d17f94_64 (e : Evidence) :
    (review check_8197d3d17f94_64 e = present check_8197d3d17f94_64.mode ↔ eligible check_8197d3d17f94_64 e ∧
      e.confirms check_8197d3d17f94_64.conduct = .yes ∧ e.refutes check_8197d3d17f94_64.conduct = .no) ∧
    (review check_8197d3d17f94_64 e = absent check_8197d3d17f94_64.mode ↔ eligible check_8197d3d17f94_64 e ∧
      e.confirms check_8197d3d17f94_64.conduct = .no ∧ e.refutes check_8197d3d17f94_64.conduct = .yes) ∧
    (review check_8197d3d17f94_64 e = .conflict ↔ eligible check_8197d3d17f94_64 e ∧
      e.confirms check_8197d3d17f94_64.conduct = .yes ∧ e.refutes check_8197d3d17f94_64.conduct = .yes) :=
  outcomes check_8197d3d17f94_64 e
example : tests check_8197d3d17f94_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第三条（节选）　基层网格化服务管理应当坚持党委领导、党政统筹、社会协同、公众参与、法治保障、科技支撑的原则，以基层党建引领基层治理，以人民为中心，构建信息化管理、精细化服务、多元化参与、多网格合一的社会治理新模式。
应为事项正反记录核对
-/
def check_049aef27d1f1_3 : Rule :=
  ⟨"基层网格化服务管理", .duty, "坚持党委领导、党政统筹、社会协同、公众参与、法治保障、科技支撑的原则，以基层党建引领基层治理，以人民为中心，构建信息化管理、精细化服务、多元化参与、多网格合一的社会治理新模式"⟩
theorem rule_049aef27d1f1_3 (e : Evidence) :
    (review check_049aef27d1f1_3 e = present check_049aef27d1f1_3.mode ↔ eligible check_049aef27d1f1_3 e ∧
      e.confirms check_049aef27d1f1_3.conduct = .yes ∧ e.refutes check_049aef27d1f1_3.conduct = .no) ∧
    (review check_049aef27d1f1_3 e = absent check_049aef27d1f1_3.mode ↔ eligible check_049aef27d1f1_3 e ∧
      e.confirms check_049aef27d1f1_3.conduct = .no ∧ e.refutes check_049aef27d1f1_3.conduct = .yes) ∧
    (review check_049aef27d1f1_3 e = .conflict ↔ eligible check_049aef27d1f1_3 e ∧
      e.confirms check_049aef27d1f1_3.conduct = .yes ∧ e.refutes check_049aef27d1f1_3.conduct = .yes) :=
  outcomes check_049aef27d1f1_3 e
example : tests check_049aef27d1f1_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_2a5cc839d0b2_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_2a5cc839d0b2_3 (e : Evidence) :
    (review check_2a5cc839d0b2_3 e = present check_2a5cc839d0b2_3.mode ↔ eligible check_2a5cc839d0b2_3 e ∧
      e.confirms check_2a5cc839d0b2_3.conduct = .yes ∧ e.refutes check_2a5cc839d0b2_3.conduct = .no) ∧
    (review check_2a5cc839d0b2_3 e = absent check_2a5cc839d0b2_3.mode ↔ eligible check_2a5cc839d0b2_3 e ∧
      e.confirms check_2a5cc839d0b2_3.conduct = .no ∧ e.refutes check_2a5cc839d0b2_3.conduct = .yes) ∧
    (review check_2a5cc839d0b2_3 e = .conflict ↔ eligible check_2a5cc839d0b2_3 e ∧
      e.confirms check_2a5cc839d0b2_3.conduct = .yes ∧ e.refutes check_2a5cc839d0b2_3.conduct = .yes) :=
  outcomes check_2a5cc839d0b2_3 e
example : tests check_2a5cc839d0b2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第十五条（节选）　石材、木料加工等易产生扬尘的企业，应当在生产加工区域设置封闭罩棚，配备抑尘、除尘、防尘设备或者采取湿法作业等扬尘污染防治措施。
应为事项正反记录核对
-/
def check_3577e14b683f_15 : Rule :=
  ⟨"石材、木料加工等易产生扬尘的企业，", .duty, "在生产加工区域设置封闭罩棚，配备抑尘、除尘、防尘设备或者采取湿法作业等扬尘污染防治措施"⟩
theorem rule_3577e14b683f_15 (e : Evidence) :
    (review check_3577e14b683f_15 e = present check_3577e14b683f_15.mode ↔ eligible check_3577e14b683f_15 e ∧
      e.confirms check_3577e14b683f_15.conduct = .yes ∧ e.refutes check_3577e14b683f_15.conduct = .no) ∧
    (review check_3577e14b683f_15 e = absent check_3577e14b683f_15.mode ↔ eligible check_3577e14b683f_15 e ∧
      e.confirms check_3577e14b683f_15.conduct = .no ∧ e.refutes check_3577e14b683f_15.conduct = .yes) ∧
    (review check_3577e14b683f_15 e = .conflict ↔ eligible check_3577e14b683f_15 e ∧
      e.confirms check_3577e14b683f_15.conduct = .yes ∧ e.refutes check_3577e14b683f_15.conduct = .yes) :=
  outcomes check_3577e14b683f_15 e
example : tests check_3577e14b683f_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第九条（节选）　马颊河保护规划是本行政区域内马颊河建设、保护和管理的基本依据，有关单位和个人应当严格执行。
应为事项正反记录核对
-/
def check_64efa20cae60_9 : Rule :=
  ⟨"马颊河保护规划是本行政区域内马颊河建设、保护和管理的基本依据，有关单位和个人", .duty, "严格执行"⟩
theorem rule_64efa20cae60_9 (e : Evidence) :
    (review check_64efa20cae60_9 e = present check_64efa20cae60_9.mode ↔ eligible check_64efa20cae60_9 e ∧
      e.confirms check_64efa20cae60_9.conduct = .yes ∧ e.refutes check_64efa20cae60_9.conduct = .no) ∧
    (review check_64efa20cae60_9 e = absent check_64efa20cae60_9.mode ↔ eligible check_64efa20cae60_9 e ∧
      e.confirms check_64efa20cae60_9.conduct = .no ∧ e.refutes check_64efa20cae60_9.conduct = .yes) ∧
    (review check_64efa20cae60_9 e = .conflict ↔ eligible check_64efa20cae60_9 e ∧
      e.confirms check_64efa20cae60_9.conduct = .yes ∧ e.refutes check_64efa20cae60_9.conduct = .yes) :=
  outcomes check_64efa20cae60_9 e
example : tests check_64efa20cae60_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
