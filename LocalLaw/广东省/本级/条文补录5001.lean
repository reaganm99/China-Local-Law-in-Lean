import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第二条（节选）　本条例适用于本省行政区域内东江、西江、北江、韩江流域水资源管理活动。
地域与主事项核对
-/
def check_7ddfa9096da2_2 : Rule := ⟨"本省行政区域内", "东江、西江、北江、韩江流域水资源管理活动", none⟩
theorem rule_7ddfa9096da2_2 (e : Evidence) :
    matched (review check_7ddfa9096da2_2 e) ↔ (e check_7ddfa9096da2_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7ddfa9096da2_2).excluded = .no ∧
      ((e check_7ddfa9096da2_2).primary "东江、西江、北江、韩江流域水资源管理活动" = .yes ∨ extensionFact check_7ddfa9096da2_2 (e check_7ddfa9096da2_2) = .yes) :=
  review_iff check_7ddfa9096da2_2 e
example : tests check_7ddfa9096da2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第二条（节选）　本条例适用于本省行政区域内促进中小企业发展的活动。
地域与主事项核对
-/
def check_319a5831a2b3_2 : Rule := ⟨"本省行政区域内", "促进中小企业发展的活动", none⟩
theorem rule_319a5831a2b3_2 (e : Evidence) :
    matched (review check_319a5831a2b3_2 e) ↔ (e check_319a5831a2b3_2).withinArea "本省行政区域内" = .yes ∧
      (e check_319a5831a2b3_2).excluded = .no ∧
      ((e check_319a5831a2b3_2).primary "促进中小企业发展的活动" = .yes ∨ extensionFact check_319a5831a2b3_2 (e check_319a5831a2b3_2) = .yes) :=
  review_iff check_319a5831a2b3_2 e
example : tests check_319a5831a2b3_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d24bfe6322b
原文节选
第二条（节选）　本条例适用于本省行政区域内的农村供水工程规划建设、运行管护和供水用水及其监督管理等活动。
地域与主事项核对
-/
def check_941dbcbe1aaf_2 : Rule := ⟨"本省行政区域内", "的农村供水工程规划建设、运行管护和供水用水及其监督管理等活动", none⟩
theorem rule_941dbcbe1aaf_2 (e : Evidence) :
    matched (review check_941dbcbe1aaf_2 e) ↔ (e check_941dbcbe1aaf_2).withinArea "本省行政区域内" = .yes ∧
      (e check_941dbcbe1aaf_2).excluded = .no ∧
      ((e check_941dbcbe1aaf_2).primary "的农村供水工程规划建设、运行管护和供水用水及其监督管理等活动" = .yes ∨ extensionFact check_941dbcbe1aaf_2 (e check_941dbcbe1aaf_2) = .yes) :=
  review_iff check_941dbcbe1aaf_2 e
example : tests check_941dbcbe1aaf_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省外商投资企业与来料加工企业直通港澳自货自运厂车行政许可规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2257c928048c
原文节选
第二条（节选）　本省行政区域内依法成立的外商投资企业、来料加工企业直通港澳自货自运厂车的行政许可，适用本规定。
地域与主事项核对
-/
def check_2be31e462720_2 : Rule := ⟨"本省行政区域内", "依法成立的外商投资企业、来料加工企业直通港澳自货自运厂车的行政许可", none⟩
theorem rule_2be31e462720_2 (e : Evidence) :
    matched (review check_2be31e462720_2 e) ↔ (e check_2be31e462720_2).withinArea "本省行政区域内" = .yes ∧
      (e check_2be31e462720_2).excluded = .no ∧
      ((e check_2be31e462720_2).primary "依法成立的外商投资企业、来料加工企业直通港澳自货自运厂车的行政许可" = .yes ∨ extensionFact check_2be31e462720_2 (e check_2be31e462720_2) = .yes) :=
  review_iff check_2be31e462720_2 e
example : tests check_2be31e462720_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第二条（节选）　本条例适用于本省行政区域内的企业、民办非企业单位、个体经济组织、基金会、会计师事务所、律师事务所等组织（以下统称用人单位）和与之建立劳动关系的劳动者。
地域与主事项核对
-/
def check_f9550d03b971_2 : Rule := ⟨"本省行政区域内", "的企业、民办非企业单位、个体经济组织、基金会、会计师事务所、律师事务所等组织（以下统称用人单位）和与之建立劳动关系的劳动者", none⟩
theorem rule_f9550d03b971_2 (e : Evidence) :
    matched (review check_f9550d03b971_2 e) ↔ (e check_f9550d03b971_2).withinArea "本省行政区域内" = .yes ∧
      (e check_f9550d03b971_2).excluded = .no ∧
      ((e check_f9550d03b971_2).primary "的企业、民办非企业单位、个体经济组织、基金会、会计师事务所、律师事务所等组织（以下统称用人单位）和与之建立劳动关系的劳动者" = .yes ∨ extensionFact check_f9550d03b971_2 (e check_f9550d03b971_2) = .yes) :=
  review_iff check_f9550d03b971_2 e
example : tests check_f9550d03b971_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二条（节选）　本省行政区域内从事建设工程勘察、设计活动适用本条例。
地域与主事项核对
-/
def check_7dc95508f848_2 : Rule := ⟨"本省行政区域内", "从事建设工程勘察、设计活动", none⟩
theorem rule_7dc95508f848_2 (e : Evidence) :
    matched (review check_7dc95508f848_2 e) ↔ (e check_7dc95508f848_2).withinArea "本省行政区域内" = .yes ∧
      (e check_7dc95508f848_2).excluded = .no ∧
      ((e check_7dc95508f848_2).primary "从事建设工程勘察、设计活动" = .yes ∨ extensionFact check_7dc95508f848_2 (e check_7dc95508f848_2) = .yes) :=
  review_iff check_7dc95508f848_2 e
example : tests check_7dc95508f848_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二条（节选）　本条例适用于本省行政区域内森林火灾的预防、扑救及灾后处置。
地域与主事项核对
-/
def check_c93d9065b1c4_2 : Rule := ⟨"本省行政区域内", "森林火灾的预防、扑救及灾后处置", none⟩
theorem rule_c93d9065b1c4_2 (e : Evidence) :
    matched (review check_c93d9065b1c4_2 e) ↔ (e check_c93d9065b1c4_2).withinArea "本省行政区域内" = .yes ∧
      (e check_c93d9065b1c4_2).excluded = .no ∧
      ((e check_c93d9065b1c4_2).primary "森林火灾的预防、扑救及灾后处置" = .yes ∨ extensionFact check_c93d9065b1c4_2 (e check_c93d9065b1c4_2) = .yes) :=
  review_iff check_c93d9065b1c4_2 e
example : tests check_c93d9065b1c4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224028cc0312
原文节选
第二条（节选）　本条例适用于本省行政区域内流动人口的居住管理、权益保障和公共服务。
地域与主事项核对
-/
def check_a6d1dc385501_2 : Rule := ⟨"本省行政区域内", "流动人口的居住管理、权益保障和公共服务", none⟩
theorem rule_a6d1dc385501_2 (e : Evidence) :
    matched (review check_a6d1dc385501_2 e) ↔ (e check_a6d1dc385501_2).withinArea "本省行政区域内" = .yes ∧
      (e check_a6d1dc385501_2).excluded = .no ∧
      ((e check_a6d1dc385501_2).primary "流动人口的居住管理、权益保障和公共服务" = .yes ∨ extensionFact check_a6d1dc385501_2 (e check_a6d1dc385501_2) = .yes) :=
  review_iff check_a6d1dc385501_2 e
example : tests check_a6d1dc385501_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第二条（节选）　本条例适用于本省行政区域内特种设备的生产、经营、使用、检验、检测（以下统称特种设备活动）和特种设备安全的监督管理。
地域与主事项核对
-/
def check_ecbb29321be5_2 : Rule := ⟨"本省行政区域内", "特种设备的生产、经营、使用、检验、检测（以下统称特种设备活动）和特种设备安全的监督管理", none⟩
theorem rule_ecbb29321be5_2 (e : Evidence) :
    matched (review check_ecbb29321be5_2 e) ↔ (e check_ecbb29321be5_2).withinArea "本省行政区域内" = .yes ∧
      (e check_ecbb29321be5_2).excluded = .no ∧
      ((e check_ecbb29321be5_2).primary "特种设备的生产、经营、使用、检验、检测（以下统称特种设备活动）和特种设备安全的监督管理" = .yes ∨ extensionFact check_ecbb29321be5_2 (e check_ecbb29321be5_2) = .yes) :=
  review_iff check_ecbb29321be5_2 e
example : tests check_ecbb29321be5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3ad3a22b9
原文节选
第二条（节选）　本条例适用于本省行政区域内的电梯使用以及与电梯使用安全相关的制造、安装、改造、修理、维护保养、检验检测、应急处置、监督管理等活动。
地域与主事项核对
-/
def check_14da31b3fd67_2 : Rule := ⟨"本省行政区域内", "的电梯使用以及与电梯使用安全相关的制造、安装、改造、修理、维护保养、检验检测、应急处置、监督管理等活动", none⟩
theorem rule_14da31b3fd67_2 (e : Evidence) :
    matched (review check_14da31b3fd67_2 e) ↔ (e check_14da31b3fd67_2).withinArea "本省行政区域内" = .yes ∧
      (e check_14da31b3fd67_2).excluded = .no ∧
      ((e check_14da31b3fd67_2).primary "的电梯使用以及与电梯使用安全相关的制造、安装、改造、修理、维护保养、检验检测、应急处置、监督管理等活动" = .yes ∨ extensionFact check_14da31b3fd67_2 (e check_14da31b3fd67_2) = .yes) :=
  review_iff check_14da31b3fd67_2 e
example : tests check_14da31b3fd67_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省突发公共卫生事件应急办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e62a4f2548
原文节选
第三条（节选）　本省行政区域内突发事件应急处理工作适用本办法。
地域与主事项核对
-/
def check_e2a7e3873933_3 : Rule := ⟨"本省行政区域内", "突发事件应急处理工作", none⟩
theorem rule_e2a7e3873933_3 (e : Evidence) :
    matched (review check_e2a7e3873933_3 e) ↔ (e check_e2a7e3873933_3).withinArea "本省行政区域内" = .yes ∧
      (e check_e2a7e3873933_3).excluded = .no ∧
      ((e check_e2a7e3873933_3).primary "突发事件应急处理工作" = .yes ∨ extensionFact check_e2a7e3873933_3 (e check_e2a7e3873933_3) = .yes) :=
  review_iff check_e2a7e3873933_3 e
example : tests check_e2a7e3873933_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二条（节选）　本条例适用于本省行政区域内食品生产加工小作坊和食品摊贩的生产经营及其监督管理等相关活动。
地域与主事项核对
-/
def check_3a2b557dc59b_2 : Rule := ⟨"本省行政区域内", "食品生产加工小作坊和食品摊贩的生产经营及其监督管理等相关活动", none⟩
theorem rule_3a2b557dc59b_2 (e : Evidence) :
    matched (review check_3a2b557dc59b_2 e) ↔ (e check_3a2b557dc59b_2).withinArea "本省行政区域内" = .yes ∧
      (e check_3a2b557dc59b_2).excluded = .no ∧
      ((e check_3a2b557dc59b_2).primary "食品生产加工小作坊和食品摊贩的生产经营及其监督管理等相关活动" = .yes ∨ extensionFact check_3a2b557dc59b_2 (e check_3a2b557dc59b_2) = .yes) :=
  review_iff check_3a2b557dc59b_2 e
example : tests check_3a2b557dc59b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二条（节选）　本省行政区域内的高等学校学生实习与本省常住户口的高等学校毕业生就业见习，适用本条例。
地域与主事项核对
-/
def check_ba9d2c273243_2 : Rule := ⟨"本省行政区域内", "的高等学校学生实习与本省常住户口的高等学校毕业生就业见习", none⟩
theorem rule_ba9d2c273243_2 (e : Evidence) :
    matched (review check_ba9d2c273243_2 e) ↔ (e check_ba9d2c273243_2).withinArea "本省行政区域内" = .yes ∧
      (e check_ba9d2c273243_2).excluded = .no ∧
      ((e check_ba9d2c273243_2).primary "的高等学校学生实习与本省常住户口的高等学校毕业生就业见习" = .yes ∨ extensionFact check_ba9d2c273243_2 (e check_ba9d2c273243_2) = .yes) :=
  review_iff check_ba9d2c273243_2 e
example : tests check_ba9d2c273243_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
