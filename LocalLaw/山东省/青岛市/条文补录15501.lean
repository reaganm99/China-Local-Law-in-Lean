import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第三十五条（节选）　违反本办法第二十九条、第三十条、第三十一条规定的，由城管执法、规划、工商、公安、文化等行政管理部门或者镇人民政府依照有关法律、法规的规定处理。
明示条件分句·处理依据转引核对
-/
def check_ac34d7313b31_35 : Rule :=
  ⟨"违反本办法第二十九条、第三十条、第三十一条规定的", "由城管执法、规划、工商、公安、文化等行政管理部门或者镇人民政府依照有关法律、法规的规定处理", .refer⟩
theorem rule_ac34d7313b31_35 (e : Evidence) :
    inspectCase check_ac34d7313b31_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ac34d7313b31_35.situation = .yes ∧ e.responseScope check_ac34d7313b31_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ac34d7313b31_35.branch e = .yes ∧
    e.record check_ac34d7313b31_35.branch check_ac34d7313b31_35.response = .yes :=
  documented_iff check_ac34d7313b31_35 e
example : tests check_ac34d7313b31_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第三十三条（节选）　有关单位违反本条例规定，拒绝配合价格主管部门依法实施价格监测专项调查的，由价格主管部门予以警告，可以并处二千元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_daec50664faf_33 : Rule :=
  ⟨"有关单位违反本条例规定，拒绝配合价格主管部门依法实施价格监测专项调查的", "由价格主管部门予以警告，可以并处二千元罚款", .impose⟩
theorem rule_daec50664faf_33 (e : Evidence) :
    inspectCase check_daec50664faf_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_daec50664faf_33.situation = .yes ∧ e.responseScope check_daec50664faf_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_daec50664faf_33.branch e = .yes ∧
    e.record check_daec50664faf_33.branch check_daec50664faf_33.response = .yes :=
  documented_iff check_daec50664faf_33 e
example : tests check_daec50664faf_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十二条（节选）　违反本条例规定，擅自设置、撤除道路停车泊位或者设置影响道路停车泊位使用障碍的，由公安机关交通管理部门责令限期改正,可以处五百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_709e18a77cb9_62 : Rule :=
  ⟨"违反本条例规定，擅自设置、撤除道路停车泊位或者设置影响道路停车泊位使用障碍的", "由公安机关交通管理部门责令限期改正,可以处五百元罚款", .impose⟩
theorem rule_709e18a77cb9_62 (e : Evidence) :
    inspectCase check_709e18a77cb9_62 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_709e18a77cb9_62.situation = .yes ∧ e.responseScope check_709e18a77cb9_62.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_709e18a77cb9_62.branch e = .yes ∧
    e.record check_709e18a77cb9_62.branch check_709e18a77cb9_62.response = .yes :=
  documented_iff check_709e18a77cb9_62 e
example : tests check_709e18a77cb9_62 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a12021025359
原文节选
第六十三条（节选）　违反本条例规定，提供经营服务的停车场未按照规定办理市场主体登记，或者有未按照规定明码标价、未依法收取机动车停放服务费等价格违法行为的，由市场监管部门依照相关法律、法规的规定处理、处罚。
明示条件分句·处罚条件及认定核对
-/
def check_709e18a77cb9_63 : Rule :=
  ⟨"违反本条例规定，提供经营服务的停车场未按照规定办理市场主体登记，或者有未按照规定明码标价、未依法收取机动车停放服务费等价格违法行为的", "由市场监管部门依照相关法律、法规的规定处理、处罚", .impose⟩
theorem rule_709e18a77cb9_63 (e : Evidence) :
    inspectCase check_709e18a77cb9_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_709e18a77cb9_63.situation = .yes ∧ e.responseScope check_709e18a77cb9_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_709e18a77cb9_63.branch e = .yes ∧
    e.record check_709e18a77cb9_63.branch check_709e18a77cb9_63.response = .yes :=
  documented_iff check_709e18a77cb9_63 e
example : tests check_709e18a77cb9_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e32d308e5
原文节选
第五十一条（节选）　违反价格、公安消防、食品安全、公共卫生等有关管理规定的，由有关部门依法处罚。
明示条件分句·处罚条件及认定核对
-/
def check_ad080f2d3d6f_51 : Rule :=
  ⟨"违反价格、公安消防、食品安全、公共卫生等有关管理规定的", "由有关部门依法处罚", .impose⟩
theorem rule_ad080f2d3d6f_51 (e : Evidence) :
    inspectCase check_ad080f2d3d6f_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ad080f2d3d6f_51.situation = .yes ∧ e.responseScope check_ad080f2d3d6f_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ad080f2d3d6f_51.branch e = .yes ∧
    e.record check_ad080f2d3d6f_51.branch check_ad080f2d3d6f_51.response = .yes :=
  documented_iff check_ad080f2d3d6f_51 e
example : tests check_ad080f2d3d6f_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十二条（节选）　凡因检查不周或维修不及时，致使承租人遭受经济损失的，房产出租单位要负责赔偿。
明示条件分句·赔偿和致损归属核对
-/
def check_4b8f453a6c21_32 : Rule :=
  ⟨"凡因检查不周或维修不及时，致使承租人遭受经济损失的", "房产出租单位要负责赔偿", .compensate⟩
theorem rule_4b8f453a6c21_32 (e : Evidence) :
    inspectCase check_4b8f453a6c21_32 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b8f453a6c21_32.situation = .yes ∧ e.responseScope check_4b8f453a6c21_32.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b8f453a6c21_32.branch e = .yes ∧
    e.record check_4b8f453a6c21_32.branch check_4b8f453a6c21_32.response = .yes :=
  documented_iff check_4b8f453a6c21_32 e
example : tests check_4b8f453a6c21_32 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第三十七条（节选）　违反本暂行办法，触犯《中华人民共和国治安管理处罚法》的，由公安机关给予治安处罚；
明示条件分句·处罚条件及认定核对
-/
def check_4b8f453a6c21_37 : Rule :=
  ⟨"违反本暂行办法，触犯《中华人民共和国治安管理处罚法》的", "由公安机关给予治安处罚", .impose⟩
theorem rule_4b8f453a6c21_37 (e : Evidence) :
    inspectCase check_4b8f453a6c21_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4b8f453a6c21_37.situation = .yes ∧ e.responseScope check_4b8f453a6c21_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4b8f453a6c21_37.branch e = .yes ∧
    e.record check_4b8f453a6c21_37.branch check_4b8f453a6c21_37.response = .yes :=
  documented_iff check_4b8f453a6c21_37 e
example : tests check_4b8f453a6c21_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb15e5af7867
原文节选
第三十条（节选）　违反森林防火有关规定，依照国务院《森林防火条例》应当处罚的，由林业、园林等主管部门依法予以处罚。
明示条件分句·处罚条件及认定核对
-/
def check_2dab0be2905e_30 : Rule :=
  ⟨"违反森林防火有关规定，依照国务院《森林防火条例》应当处罚的", "由林业、园林等主管部门依法予以处罚", .impose⟩
theorem rule_2dab0be2905e_30 (e : Evidence) :
    inspectCase check_2dab0be2905e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2dab0be2905e_30.situation = .yes ∧ e.responseScope check_2dab0be2905e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2dab0be2905e_30.branch e = .yes ∧
    e.record check_2dab0be2905e_30.branch check_2dab0be2905e_30.response = .yes :=
  documented_iff check_2dab0be2905e_30 e
example : tests check_2dab0be2905e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第四十九条（节选）　用人单位未按照规定缴纳残疾人就业保障金的，由财政部门予以警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_99d386e0fb91_49 : Rule :=
  ⟨"用人单位未按照规定缴纳残疾人就业保障金的", "由财政部门予以警告，责令限期缴纳", .impose⟩
theorem rule_99d386e0fb91_49 (e : Evidence) :
    inspectCase check_99d386e0fb91_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_99d386e0fb91_49.situation = .yes ∧ e.responseScope check_99d386e0fb91_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_99d386e0fb91_49.branch e = .yes ∧
    e.record check_99d386e0fb91_49.branch check_99d386e0fb91_49.response = .yes :=
  documented_iff check_99d386e0fb91_49 e
example : tests check_99d386e0fb91_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第四十八条（节选）　对拒绝、阻挠行政执法人员依法执行公务，违反社会治安管理有关规定的，由公安机关依法给予处罚。
明示条件分句·处罚条件及认定核对
-/
def check_a4849ce809c9_48 : Rule :=
  ⟨"对拒绝、阻挠行政执法人员依法执行公务，违反社会治安管理有关规定的", "由公安机关依法给予处罚", .impose⟩
theorem rule_a4849ce809c9_48 (e : Evidence) :
    inspectCase check_a4849ce809c9_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a4849ce809c9_48.situation = .yes ∧ e.responseScope check_a4849ce809c9_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a4849ce809c9_48.branch e = .yes ∧
    e.record check_a4849ce809c9_48.branch check_a4849ce809c9_48.response = .yes :=
  documented_iff check_a4849ce809c9_48 e
example : tests check_a4849ce809c9_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《青岛市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165564c2da6057f
原文节选
第五十条（节选）　违反本条例有关轨道交通规划、建设、城市管理、安全、应急以及价格管理规定的，由相关部门依照有关法律、法规处理。
明示条件分句·处理依据转引核对
-/
def check_b80a31a8a63a_50 : Rule :=
  ⟨"违反本条例有关轨道交通规划、建设、城市管理、安全、应急以及价格管理规定的", "由相关部门依照有关法律、法规处理", .refer⟩
theorem rule_b80a31a8a63a_50 (e : Evidence) :
    inspectCase check_b80a31a8a63a_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b80a31a8a63a_50.situation = .yes ∧ e.responseScope check_b80a31a8a63a_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b80a31a8a63a_50.branch e = .yes ∧
    e.record check_b80a31a8a63a_50.branch check_b80a31a8a63a_50.response = .yes :=
  documented_iff check_b80a31a8a63a_50 e
example : tests check_b80a31a8a63a_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十六条（节选）　违反本条例规定，实施违法建设的，查处机关除依法对违法建(构)筑物进行处置外，还应当按照相关法律、法规的规定对当事人处以罚款。
明示条件分句·处罚条件及认定核对
-/
def check_c24146af72c0_36 : Rule :=
  ⟨"违反本条例规定，实施违法建设的", "查处机关除依法对违法建(构)筑物进行处置外，还应当按照相关法律、法规的规定对当事人处以罚款", .impose⟩
theorem rule_c24146af72c0_36 (e : Evidence) :
    inspectCase check_c24146af72c0_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c24146af72c0_36.situation = .yes ∧ e.responseScope check_c24146af72c0_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c24146af72c0_36.branch e = .yes ∧
    e.record check_c24146af72c0_36.branch check_c24146af72c0_36.response = .yes :=
  documented_iff check_c24146af72c0_36 e
example : tests check_c24146af72c0_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
