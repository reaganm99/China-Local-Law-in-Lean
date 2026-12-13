import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第四十二条（节选）　违反本条例规定的其他行为，法律、行政法规规定由其他行政部门实施处罚的，依照法律、行政法规的规定执行。
处理依据转引核对
-/
def check_ecad950d4b36_42 : Rule :=
  ⟨"违反本条例规定的其他行为，法律、行政法规规定由其他行政部门实施处罚的", "依照法律、行政法规的规定执行", .refer⟩
theorem rule_ecad950d4b36_42 (e : Evidence) :
    inspectCase check_ecad950d4b36_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ecad950d4b36_42.situation = .yes ∧ e.responseScope check_ecad950d4b36_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ecad950d4b36_42.branch e = .yes ∧
    e.record check_ecad950d4b36_42.branch check_ecad950d4b36_42.response = .yes :=
  documented_iff check_ecad950d4b36_42 e
example : tests check_ecad950d4b36_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十条（节选）　产品标识不符合本条例第十九条第一款、第二十条规定的，依照《产品质量法》第五十四条的规定予以处罚。
处理依据转引核对
-/
def check_4fa737f7272e_30 : Rule :=
  ⟨"产品标识不符合本条例第十九条第一款、第二十条规定的", "依照《产品质量法》第五十四条的规定予以处罚", .refer⟩
theorem rule_4fa737f7272e_30 (e : Evidence) :
    inspectCase check_4fa737f7272e_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fa737f7272e_30.situation = .yes ∧ e.responseScope check_4fa737f7272e_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fa737f7272e_30.branch e = .yes ∧
    e.record check_4fa737f7272e_30.branch check_4fa737f7272e_30.response = .yes :=
  documented_iff check_4fa737f7272e_30 e
example : tests check_4fa737f7272e_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十五条（节选）　因产品存在质量问题，销售者故意拖延或者无理拒绝修理、更换、退货或者赔偿损失要求的，责令改正；拒不改正的，处以该产品货值金额一倍至五倍罚款。
责令事项及前提核对
-/
def check_4fa737f7272e_35 : Rule :=
  ⟨"因产品存在质量问题，销售者故意拖延或者无理拒绝修理、更换、退货或者赔偿损失要求的", "责令改正", .rectify⟩
theorem rule_4fa737f7272e_35 (e : Evidence) :
    inspectCase check_4fa737f7272e_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fa737f7272e_35.situation = .yes ∧ e.responseScope check_4fa737f7272e_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fa737f7272e_35.branch e = .yes ∧
    e.record check_4fa737f7272e_35.branch check_4fa737f7272e_35.response = .yes :=
  documented_iff check_4fa737f7272e_35 e
example : tests check_4fa737f7272e_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十六条（节选）　拒绝接受依法进行的产品质量监督检查的，依照《产品质量法》第五十六条的规定予以处罚。
处理依据转引核对
-/
def check_4fa737f7272e_36 : Rule :=
  ⟨"拒绝接受依法进行的产品质量监督检查的", "依照《产品质量法》第五十六条的规定予以处罚", .refer⟩
theorem rule_4fa737f7272e_36 (e : Evidence) :
    inspectCase check_4fa737f7272e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fa737f7272e_36.situation = .yes ∧ e.responseScope check_4fa737f7272e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fa737f7272e_36.branch e = .yes ∧
    e.record check_4fa737f7272e_36.branch check_4fa737f7272e_36.response = .yes :=
  documented_iff check_4fa737f7272e_36 e
example : tests check_4fa737f7272e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第四十条（节选）　从事产品质量监督管理的国家工作人员滥用职权、玩忽职守、徇私舞弊，不构成犯罪的，由其行政主管部门或者监察机关给予处分。
处分对象及认定核对
-/
def check_4fa737f7272e_40 : Rule :=
  ⟨"从事产品质量监督管理的国家工作人员滥用职权、玩忽职守、徇私舞弊，不构成犯罪的", "由其行政主管部门或者监察机关给予处分", .discipline⟩
theorem rule_4fa737f7272e_40 (e : Evidence) :
    inspectCase check_4fa737f7272e_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fa737f7272e_40.situation = .yes ∧ e.responseScope check_4fa737f7272e_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fa737f7272e_40.branch e = .yes ∧
    e.record check_4fa737f7272e_40.branch check_4fa737f7272e_40.response = .yes :=
  documented_iff check_4fa737f7272e_40 e
example : tests check_4fa737f7272e_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第四十二条（节选）　法律、行政法规对行使行政处罚权的机关另有规定的，依照有关法律、行政法规的规定执行。
处理依据转引核对
-/
def check_4fa737f7272e_42 : Rule :=
  ⟨"法律、行政法规对行使行政处罚权的机关另有规定的", "依照有关法律、行政法规的规定执行", .refer⟩
theorem rule_4fa737f7272e_42 (e : Evidence) :
    inspectCase check_4fa737f7272e_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4fa737f7272e_42.situation = .yes ∧ e.responseScope check_4fa737f7272e_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4fa737f7272e_42.branch e = .yes ∧
    e.record check_4fa737f7272e_42.branch check_4fa737f7272e_42.response = .yes :=
  documented_iff check_4fa737f7272e_42 e
example : tests check_4fa737f7272e_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第五十二条（节选）　（四）泄露或者违法使用所知悉的求职者个人信息，按照有关个人信息保护的法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_c2c209d22cd7_52 : Rule :=
  ⟨"（四）泄露或者违法使用所知悉的求职者个人信息", "按照有关个人信息保护的法律、法规的规定予以处罚", .refer⟩
theorem rule_c2c209d22cd7_52 (e : Evidence) :
    inspectCase check_c2c209d22cd7_52 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c2c209d22cd7_52.situation = .yes ∧ e.responseScope check_c2c209d22cd7_52.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c2c209d22cd7_52.branch e = .yes ∧
    e.record check_c2c209d22cd7_52.branch check_c2c209d22cd7_52.response = .yes :=
  documented_iff check_c2c209d22cd7_52 e
example : tests check_c2c209d22cd7_52 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第二十八条（节选）　违反本条例第六条、第八条、第十一条、第十二条规定的，依法给予处分。
处分对象及认定核对
-/
def check_9c6fca3bdf23_28 : Rule :=
  ⟨"违反本条例第六条、第八条、第十一条、第十二条规定的", "依法给予处分", .discipline⟩
theorem rule_9c6fca3bdf23_28 (e : Evidence) :
    inspectCase check_9c6fca3bdf23_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c6fca3bdf23_28.situation = .yes ∧ e.responseScope check_9c6fca3bdf23_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c6fca3bdf23_28.branch e = .yes ∧
    e.record check_9c6fca3bdf23_28.branch check_9c6fca3bdf23_28.response = .yes :=
  documented_iff check_9c6fca3bdf23_28 e
example : tests check_9c6fca3bdf23_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第二十九条（节选）　违反本条例第十九条规定增加企业负担的，由其所在单位或者上级主管机关责令其停止违法行为，退还企业有关财物或者费用，并依法给予处分。
责令事项及前提核对
-/
def check_9c6fca3bdf23_29 : Rule :=
  ⟨"违反本条例第十九条规定增加企业负担的", "由其所在单位或者上级主管机关责令其停止违法行为，退还企业有关财物或者费用，并依法给予处分", .rectify⟩
theorem rule_9c6fca3bdf23_29 (e : Evidence) :
    inspectCase check_9c6fca3bdf23_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9c6fca3bdf23_29.situation = .yes ∧ e.responseScope check_9c6fca3bdf23_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9c6fca3bdf23_29.branch e = .yes ∧
    e.record check_9c6fca3bdf23_29.branch check_9c6fca3bdf23_29.response = .yes :=
  documented_iff check_9c6fca3bdf23_29 e
example : tests check_9c6fca3bdf23_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第三十三条（节选）　法律、行政法规对行使行政处罚权的机关另有规定的，依照有关法律、行政法规的规定执行。
处理依据转引核对
-/
def check_496b06ea21d0_33 : Rule :=
  ⟨"法律、行政法规对行使行政处罚权的机关另有规定的", "依照有关法律、行政法规的规定执行", .refer⟩
theorem rule_496b06ea21d0_33 (e : Evidence) :
    inspectCase check_496b06ea21d0_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_496b06ea21d0_33.situation = .yes ∧ e.responseScope check_496b06ea21d0_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_496b06ea21d0_33.branch e = .yes ∧
    e.record check_496b06ea21d0_33.branch check_496b06ea21d0_33.response = .yes :=
  documented_iff check_496b06ea21d0_33 e
example : tests check_496b06ea21d0_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第二十五条（节选）　负责保护性矿种监督管理的国家工作人员，滥用职权、徇私舞弊、玩忽职守，尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_8c0f1066c9fe_25 : Rule :=
  ⟨"负责保护性矿种监督管理的国家工作人员，滥用职权、徇私舞弊、玩忽职守，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_8c0f1066c9fe_25 (e : Evidence) :
    inspectCase check_8c0f1066c9fe_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c0f1066c9fe_25.situation = .yes ∧ e.responseScope check_8c0f1066c9fe_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c0f1066c9fe_25.branch e = .yes ∧
    e.record check_8c0f1066c9fe_25.branch check_8c0f1066c9fe_25.response = .yes :=
  documented_iff check_8c0f1066c9fe_25 e
example : tests check_8c0f1066c9fe_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第二十六条（节选）　违反本条例规定的行为构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_8c0f1066c9fe_26 : Rule :=
  ⟨"违反本条例规定的行为构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_8c0f1066c9fe_26 (e : Evidence) :
    inspectCase check_8c0f1066c9fe_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8c0f1066c9fe_26.situation = .yes ∧ e.responseScope check_8c0f1066c9fe_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8c0f1066c9fe_26.branch e = .yes ∧
    e.record check_8c0f1066c9fe_26.branch check_8c0f1066c9fe_26.response = .yes :=
  documented_iff check_8c0f1066c9fe_26 e
example : tests check_8c0f1066c9fe_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第五十条（节选）　违反本条例第四十二条规定办理有关行政许可或者建设用地审批的，可以撤销该行政许可或者审批，对行政许可实施机关和审批单位直接负责的主管人员和其他直接责任人员，依法给予处分；造成损失的，依法承担赔偿责任。
处分对象及认定核对
-/
def check_ce5dd1c93fb7_50 : Rule :=
  ⟨"违反本条例第四十二条规定办理有关行政许可或者建设用地审批的", "可以撤销该行政许可或者审批，对行政许可实施机关和审批单位直接负责的主管人员和其他直接责任人员，依法给予处分", .discipline⟩
theorem rule_ce5dd1c93fb7_50 (e : Evidence) :
    inspectCase check_ce5dd1c93fb7_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ce5dd1c93fb7_50.situation = .yes ∧ e.responseScope check_ce5dd1c93fb7_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ce5dd1c93fb7_50.branch e = .yes ∧
    e.record check_ce5dd1c93fb7_50.branch check_ce5dd1c93fb7_50.response = .yes :=
  documented_iff check_ce5dd1c93fb7_50 e
example : tests check_ce5dd1c93fb7_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第五十一条（节选）　法律法规对违反本条例规定的行为已设定处罚的，从其规定。
处理依据转引核对
-/
def check_9daca2d18a89_51 : Rule :=
  ⟨"法律法规对违反本条例规定的行为已设定处罚的", "从其规定", .refer⟩
theorem rule_9daca2d18a89_51 (e : Evidence) :
    inspectCase check_9daca2d18a89_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9daca2d18a89_51.situation = .yes ∧ e.responseScope check_9daca2d18a89_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9daca2d18a89_51.branch e = .yes ∧
    e.record check_9daca2d18a89_51.branch check_9daca2d18a89_51.response = .yes :=
  documented_iff check_9daca2d18a89_51 e
example : tests check_9daca2d18a89_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十七条（节选）　违反本条例规定，对因增加农民负担而引发恶性案件、严重群体性事件或者造成重大影响的其他案（事）件的，由上级行政主管机关或者监察机关依法追究直接负责的主管人员和其他直接责任人员的责任。
追责前提及认定核对
-/
def check_56059db365a8_27 : Rule :=
  ⟨"违反本条例规定，对因增加农民负担而引发恶性案件、严重群体性事件或者造成重大影响的其他案（事）件的", "由上级行政主管机关或者监察机关依法追究直接负责的主管人员和其他直接责任人员的责任", .liability⟩
theorem rule_56059db365a8_27 (e : Evidence) :
    inspectCase check_56059db365a8_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_56059db365a8_27.situation = .yes ∧ e.responseScope check_56059db365a8_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_56059db365a8_27.branch e = .yes ∧
    e.record check_56059db365a8_27.branch check_56059db365a8_27.response = .yes :=
  documented_iff check_56059db365a8_27 e
example : tests check_56059db365a8_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省出版监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d4bd24dc0
原文节选
第四十六条（节选）　违反本条例第十二条、第十三条、第十四条、第二十七条第一项、第二项规定的，依照《出版管理条例》的有关规定处罚。
处理依据转引核对
-/
def check_246ea1019564_46 : Rule :=
  ⟨"违反本条例第十二条、第十三条、第十四条、第二十七条第一项、第二项规定的", "依照《出版管理条例》的有关规定处罚", .refer⟩
theorem rule_246ea1019564_46 (e : Evidence) :
    inspectCase check_246ea1019564_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_246ea1019564_46.situation = .yes ∧ e.responseScope check_246ea1019564_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_246ea1019564_46.branch e = .yes ∧
    e.record check_246ea1019564_46.branch check_246ea1019564_46.response = .yes :=
  documented_iff check_246ea1019564_46 e
example : tests check_246ea1019564_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第二十八条（节选）　人力资源和社会保障主管部门对违反劳动保障法律、法规、规章的行为进行处罚，应当制作行政处罚决定书，并依法送达当事人。
处罚条件及认定核对
-/
def check_03cd4416a7de_28 : Rule :=
  ⟨"人力资源和社会保障主管部门对违反劳动保障法律、法规、规章的行为进行处罚", "应当制作行政处罚决定书，并依法送达当事人", .impose⟩
theorem rule_03cd4416a7de_28 (e : Evidence) :
    inspectCase check_03cd4416a7de_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_03cd4416a7de_28.situation = .yes ∧ e.responseScope check_03cd4416a7de_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_03cd4416a7de_28.branch e = .yes ∧
    e.record check_03cd4416a7de_28.branch check_03cd4416a7de_28.response = .yes :=
  documented_iff check_03cd4416a7de_28 e
example : tests check_03cd4416a7de_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第七十五条（节选）　违反本条例第六十条规定进行临时建设的，由所在地城市、县人民政府城乡规划主管部门责令当事人停止建设、限期拆除，可以并处临时建设工程造价一倍以下罚款。
处罚条件及认定核对
-/
def check_e1b3cf9d3cad_75 : Rule :=
  ⟨"违反本条例第六十条规定进行临时建设的", "由所在地城市、县人民政府城乡规划主管部门责令当事人停止建设、限期拆除，可以并处临时建设工程造价一倍以下罚款", .impose⟩
theorem rule_e1b3cf9d3cad_75 (e : Evidence) :
    inspectCase check_e1b3cf9d3cad_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e1b3cf9d3cad_75.situation = .yes ∧ e.responseScope check_e1b3cf9d3cad_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e1b3cf9d3cad_75.branch e = .yes ∧
    e.record check_e1b3cf9d3cad_75.branch check_e1b3cf9d3cad_75.response = .yes :=
  documented_iff check_e1b3cf9d3cad_75 e
example : tests check_e1b3cf9d3cad_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第二十七条（节选）　城市、县人民政府违反本条例规定，审批、修改控制性详细规划的，其审批、修改的控制性详细规划无效，由上一级人民政府责令纠正，通报批评；对有关人民政府负责人和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_466bca7dd46a_27 : Rule :=
  ⟨"城市、县人民政府违反本条例规定，审批、修改控制性详细规划的", "其审批、修改的控制性详细规划无效，由上一级人民政府责令纠正，通报批评", .rectify⟩
theorem rule_466bca7dd46a_27 (e : Evidence) :
    inspectCase check_466bca7dd46a_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_466bca7dd46a_27.situation = .yes ∧ e.responseScope check_466bca7dd46a_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_466bca7dd46a_27.branch e = .yes ∧
    e.record check_466bca7dd46a_27.branch check_466bca7dd46a_27.response = .yes :=
  documented_iff check_466bca7dd46a_27 e
example : tests check_466bca7dd46a_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第三十条（节选）　建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证及其依据的控制性详细规划的规定进行建设的，由城市、县人民政府城乡规划行政主管部门责令停止建设、限期改正，无法采取改正措施消除影响的限期拆除，并依照《中华人民共和国城乡规划法》第六十四条予以处罚；建设单位或者个人不停止建设或者逾期不改正、不拆除的，由建设工程所在地县级以上人民政府责成有关部门采取查封施工现场、强制拆除等措施。
责令事项及前提核对
-/
def check_466bca7dd46a_30 : Rule :=
  ⟨"建设单位或者个人未取得建设工程规划许可证或者未按照建设工程规划许可证及其依据的控制性详细规划的规定进行建设的", "由城市、县人民政府城乡规划行政主管部门责令停止建设、限期改正，无法采取改正措施消除影响的限期拆除，并依照《中华人民共和国城乡规划法》第六十四条予以处罚", .rectify⟩
theorem rule_466bca7dd46a_30 (e : Evidence) :
    inspectCase check_466bca7dd46a_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_466bca7dd46a_30.situation = .yes ∧ e.responseScope check_466bca7dd46a_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_466bca7dd46a_30.branch e = .yes ∧
    e.record check_466bca7dd46a_30.branch check_466bca7dd46a_30.response = .yes :=
  documented_iff check_466bca7dd46a_30 e
example : tests check_466bca7dd46a_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十三条（节选）　违反本条例第七条、第九条规定，未经批准、无权批准、越权批准或者未制定出让方案，非法出让土地使用权的，责令其限期重新依法办理审批手续，并由上级机关或者所在单位给予有关责任人员行政处分。
责令事项及前提核对
-/
def check_0a05f7f7fd9a_33 : Rule :=
  ⟨"违反本条例第七条、第九条规定，未经批准、无权批准、越权批准或者未制定出让方案，非法出让土地使用权的", "责令其限期重新依法办理审批手续，并由上级机关或者所在单位给予有关责任人员行政处分", .rectify⟩
theorem rule_0a05f7f7fd9a_33 (e : Evidence) :
    inspectCase check_0a05f7f7fd9a_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a05f7f7fd9a_33.situation = .yes ∧ e.responseScope check_0a05f7f7fd9a_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a05f7f7fd9a_33.branch e = .yes ∧
    e.record check_0a05f7f7fd9a_33.branch check_0a05f7f7fd9a_33.response = .yes :=
  documented_iff check_0a05f7f7fd9a_33 e
example : tests check_0a05f7f7fd9a_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第三十八条（节选）　土地主管部门工作人员违反本条例规定行使职权，造成土地使用者经济损失的，依照《中华人民共和国国家赔偿法》规定赔偿。
处理依据转引核对
-/
def check_0a05f7f7fd9a_38 : Rule :=
  ⟨"土地主管部门工作人员违反本条例规定行使职权，造成土地使用者经济损失的", "依照《中华人民共和国国家赔偿法》规定赔偿", .refer⟩
theorem rule_0a05f7f7fd9a_38 (e : Evidence) :
    inspectCase check_0a05f7f7fd9a_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0a05f7f7fd9a_38.situation = .yes ∧ e.responseScope check_0a05f7f7fd9a_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0a05f7f7fd9a_38.branch e = .yes ∧
    e.record check_0a05f7f7fd9a_38.branch check_0a05f7f7fd9a_38.response = .yes :=
  documented_iff check_0a05f7f7fd9a_38 e
example : tests check_0a05f7f7fd9a_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第二十九条（节选）　房地产开发企业违反本条例第七条、第八条第二款规定的，由县级以上人民政府城市规划主管部门按《江西省城乡规划条例》的规定予以处罚。
处罚条件及认定核对
-/
def check_8f8537c30b88_29 : Rule :=
  ⟨"房地产开发企业违反本条例第七条、第八条第二款规定的", "由县级以上人民政府城市规划主管部门按《江西省城乡规划条例》的规定予以处罚", .impose⟩
theorem rule_8f8537c30b88_29 (e : Evidence) :
    inspectCase check_8f8537c30b88_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f8537c30b88_29.situation = .yes ∧ e.responseScope check_8f8537c30b88_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f8537c30b88_29.branch e = .yes ∧
    e.record check_8f8537c30b88_29.branch check_8f8537c30b88_29.response = .yes :=
  documented_iff check_8f8537c30b88_29 e
example : tests check_8f8537c30b88_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十三条（节选）　房地产开发企业违反本条例第二十二条、第二十四条规定的，依照《中华人民共和国城市房地产开发经营管理条例》的规定予以处罚。
处理依据转引核对
-/
def check_8f8537c30b88_33 : Rule :=
  ⟨"房地产开发企业违反本条例第二十二条、第二十四条规定的", "依照《中华人民共和国城市房地产开发经营管理条例》的规定予以处罚", .refer⟩
theorem rule_8f8537c30b88_33 (e : Evidence) :
    inspectCase check_8f8537c30b88_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f8537c30b88_33.situation = .yes ∧ e.responseScope check_8f8537c30b88_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f8537c30b88_33.branch e = .yes ∧
    e.record check_8f8537c30b88_33.branch check_8f8537c30b88_33.response = .yes :=
  documented_iff check_8f8537c30b88_33 e
example : tests check_8f8537c30b88_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十四条（节选）　广告经营单位或者房地产开发企业违反本条例第二十五条规定的，由工商行政管理机关依照《中华人民共和国广告法》的规定予以处罚。
处罚条件及认定核对
-/
def check_8f8537c30b88_34 : Rule :=
  ⟨"广告经营单位或者房地产开发企业违反本条例第二十五条规定的", "由工商行政管理机关依照《中华人民共和国广告法》的规定予以处罚", .impose⟩
theorem rule_8f8537c30b88_34 (e : Evidence) :
    inspectCase check_8f8537c30b88_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8f8537c30b88_34.situation = .yes ∧ e.responseScope check_8f8537c30b88_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8f8537c30b88_34.branch e = .yes ∧
    e.record check_8f8537c30b88_34.branch check_8f8537c30b88_34.response = .yes :=
  documented_iff check_8f8537c30b88_34 e
example : tests check_8f8537c30b88_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十七条（节选）　国家工作人员在宗教事务管理工作中有滥用职权、玩忽职守、徇私舞弊等行为，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分。
追责前提及认定核对
-/
def check_6d7e5fd787dc_37 : Rule :=
  ⟨"国家工作人员在宗教事务管理工作中有滥用职权、玩忽职守、徇私舞弊等行为，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_6d7e5fd787dc_37 (e : Evidence) :
    inspectCase check_6d7e5fd787dc_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d7e5fd787dc_37.situation = .yes ∧ e.responseScope check_6d7e5fd787dc_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d7e5fd787dc_37.branch e = .yes ∧
    e.record check_6d7e5fd787dc_37.branch check_6d7e5fd787dc_37.response = .yes :=
  documented_iff check_6d7e5fd787dc_37 e
example : tests check_6d7e5fd787dc_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十八条（节选）　违反本条例规定，非法查封、扣押、冻结、没收、处分宗教财产，能返还的，由有关机关责令返还；造成损失的，依法承担民事责任；尚不构成犯罪的，对有关责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任。
责令事项及前提核对
-/
def check_6d7e5fd787dc_38 : Rule :=
  ⟨"违反本条例规定，非法查封、扣押、冻结、没收、处分宗教财产，能返还的", "由有关机关责令返还", .rectify⟩
theorem rule_6d7e5fd787dc_38 (e : Evidence) :
    inspectCase check_6d7e5fd787dc_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d7e5fd787dc_38.situation = .yes ∧ e.responseScope check_6d7e5fd787dc_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d7e5fd787dc_38.branch e = .yes ∧
    e.record check_6d7e5fd787dc_38.branch check_6d7e5fd787dc_38.response = .yes :=
  documented_iff check_6d7e5fd787dc_38 e
example : tests check_6d7e5fd787dc_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第四十六条（节选）　侵占、挪用工会经费和财产构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_3d0fd4af6e80_46 : Rule :=
  ⟨"侵占、挪用工会经费和财产构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_3d0fd4af6e80_46 (e : Evidence) :
    inspectCase check_3d0fd4af6e80_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3d0fd4af6e80_46.situation = .yes ∧ e.responseScope check_3d0fd4af6e80_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3d0fd4af6e80_46.branch e = .yes ∧
    e.record check_3d0fd4af6e80_46.branch check_3d0fd4af6e80_46.response = .yes :=
  documented_iff check_3d0fd4af6e80_46 e
example : tests check_3d0fd4af6e80_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第三十一条（节选）　对违法进行胎儿性别鉴定的，应当依照《中华人民共和国人口与计划生育法》和《中华人民共和国母婴保健法实施办法》的规定给予处罚。
处理依据转引核对
-/
def check_930992925cd6_31 : Rule :=
  ⟨"对违法进行胎儿性别鉴定的", "应当依照《中华人民共和国人口与计划生育法》和《中华人民共和国母婴保健法实施办法》的规定给予处罚", .refer⟩
theorem rule_930992925cd6_31 (e : Evidence) :
    inspectCase check_930992925cd6_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_930992925cd6_31.situation = .yes ∧ e.responseScope check_930992925cd6_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_930992925cd6_31.branch e = .yes ∧
    e.record check_930992925cd6_31.branch check_930992925cd6_31.response = .yes :=
  documented_iff check_930992925cd6_31 e
example : tests check_930992925cd6_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十六条（节选）　煤炭管理部门和有关部门的监督检查人员对煤矿企业和煤炭经营企业违反法律、法规的行为，有权责令改正。
责令事项及前提核对
-/
def check_837e4969f6ce_26 : Rule :=
  ⟨"煤炭管理部门和有关部门的监督检查人员对煤矿企业和煤炭经营企业违反法律、法规的行为", "有权责令改正", .rectify⟩
theorem rule_837e4969f6ce_26 (e : Evidence) :
    inspectCase check_837e4969f6ce_26 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_837e4969f6ce_26.situation = .yes ∧ e.responseScope check_837e4969f6ce_26.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_837e4969f6ce_26.branch e = .yes ∧
    e.record check_837e4969f6ce_26.branch check_837e4969f6ce_26.response = .yes :=
  documented_iff check_837e4969f6ce_26 e
example : tests check_837e4969f6ce_26 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第三十九条（节选）　矿山企业收到《安全监督指令书》后，逾期不整改的，由矿山安全监管部门处以二千元至二万元罚款，并提请县级以上人民政府责令停产整顿。
处罚条件及认定核对
-/
def check_ff68e9000a86_39 : Rule :=
  ⟨"矿山企业收到《安全监督指令书》后，逾期不整改的", "由矿山安全监管部门处以二千元至二万元罚款，并提请县级以上人民政府责令停产整顿", .impose⟩
theorem rule_ff68e9000a86_39 (e : Evidence) :
    inspectCase check_ff68e9000a86_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff68e9000a86_39.situation = .yes ∧ e.responseScope check_ff68e9000a86_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff68e9000a86_39.branch e = .yes ∧
    e.record check_ff68e9000a86_39.branch check_ff68e9000a86_39.response = .yes :=
  documented_iff check_ff68e9000a86_39 e
example : tests check_ff68e9000a86_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第六十三条（节选）　拒不改正的，依法给予处分。
处分对象及认定核对
-/
def check_a0a3e8b3a550_63 : Rule :=
  ⟨"拒不改正的", "依法给予处分", .discipline⟩
theorem rule_a0a3e8b3a550_63 (e : Evidence) :
    inspectCase check_a0a3e8b3a550_63 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a0a3e8b3a550_63.situation = .yes ∧ e.responseScope check_a0a3e8b3a550_63.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a0a3e8b3a550_63.branch e = .yes ∧
    e.record check_a0a3e8b3a550_63.branch check_a0a3e8b3a550_63.response = .yes :=
  documented_iff check_a0a3e8b3a550_63 e
example : tests check_a0a3e8b3a550_63 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第四十条（节选）　违反本办法规定，情节严重，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_ef334dbfde52_40 : Rule :=
  ⟨"违反本办法规定，情节严重，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_ef334dbfde52_40 (e : Evidence) :
    inspectCase check_ef334dbfde52_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ef334dbfde52_40.situation = .yes ∧ e.responseScope check_ef334dbfde52_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ef334dbfde52_40.branch e = .yes ∧
    e.record check_ef334dbfde52_40.branch check_ef334dbfde52_40.response = .yes :=
  documented_iff check_ef334dbfde52_40 e
example : tests check_ef334dbfde52_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第三十四条（节选）　对擅自进入有争议的山林范围内砍伐林木的，依照《中华人民共和国森林法》及其实施细则的规定追究法律责任。
处理依据转引核对
-/
def check_a044e6e804ab_34 : Rule :=
  ⟨"对擅自进入有争议的山林范围内砍伐林木的", "依照《中华人民共和国森林法》及其实施细则的规定追究法律责任", .refer⟩
theorem rule_a044e6e804ab_34 (e : Evidence) :
    inspectCase check_a044e6e804ab_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a044e6e804ab_34.situation = .yes ∧ e.responseScope check_a044e6e804ab_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a044e6e804ab_34.branch e = .yes ∧
    e.record check_a044e6e804ab_34.branch check_a044e6e804ab_34.response = .yes :=
  documented_iff check_a044e6e804ab_34 e
example : tests check_a044e6e804ab_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十八条（节选）　违反本条例第十条第一款、第十三条、第十五条、第十八条、第二十四条第二款、第二十五条、第二十六条、第二十八条、第三十条规定的，依照国务院《广播电视管理条例》《广播电视设施保护条例》和《卫星电视广播地面接收设施管理规定》等有关规定进行处罚。
处理依据转引核对
-/
def check_3c7c0a43d31e_38 : Rule :=
  ⟨"违反本条例第十条第一款、第十三条、第十五条、第十八条、第二十四条第二款、第二十五条、第二十六条、第二十八条、第三十条规定的", "依照国务院《广播电视管理条例》《广播电视设施保护条例》和《卫星电视广播地面接收设施管理规定》等有关规定进行处罚", .refer⟩
theorem rule_3c7c0a43d31e_38 (e : Evidence) :
    inspectCase check_3c7c0a43d31e_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3c7c0a43d31e_38.situation = .yes ∧ e.responseScope check_3c7c0a43d31e_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3c7c0a43d31e_38.branch e = .yes ∧
    e.record check_3c7c0a43d31e_38.branch check_3c7c0a43d31e_38.response = .yes :=
  documented_iff check_3c7c0a43d31e_38 e
example : tests check_3c7c0a43d31e_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十六条（节选）　建设单位未取得施工许可证或者开工报告未经批准，擅自施工的，责令停止施工，限期改正，处工程合同价款百分之一以上百分之二以下罚款。
责令事项及前提核对
-/
def check_8d837087e819_36 : Rule :=
  ⟨"建设单位未取得施工许可证或者开工报告未经批准，擅自施工的", "责令停止施工，限期改正，处工程合同价款百分之一以上百分之二以下罚款", .rectify⟩
theorem rule_8d837087e819_36 (e : Evidence) :
    inspectCase check_8d837087e819_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d837087e819_36.situation = .yes ∧ e.responseScope check_8d837087e819_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d837087e819_36.branch e = .yes ∧
    e.record check_8d837087e819_36.branch check_8d837087e819_36.response = .yes :=
  documented_iff check_8d837087e819_36 e
example : tests check_8d837087e819_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三十九条（节选）　承包单位将工程转包或者违法分包的，责令改正，没收违法所得，对勘察设计单位处合同约定的勘察费、设计费的百分之二十五以上百分之五十以下的罚款；对施工单位处工程合同价款0.5%以上1%以下的罚款；可以责令停业整顿，降低资质等级；情节严重的，吊销资质证书。
责令事项及前提核对
-/
def check_8d837087e819_39 : Rule :=
  ⟨"承包单位将工程转包或者违法分包的", "责令改正，没收违法所得，对勘察设计单位处合同约定的勘察费、设计费的百分之二十五以上百分之五十以下的罚款", .rectify⟩
theorem rule_8d837087e819_39 (e : Evidence) :
    inspectCase check_8d837087e819_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_8d837087e819_39.situation = .yes ∧ e.responseScope check_8d837087e819_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_8d837087e819_39.branch e = .yes ∧
    e.record check_8d837087e819_39.branch check_8d837087e819_39.response = .yes :=
  documented_iff check_8d837087e819_39 e
example : tests check_8d837087e819_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第三十六条（节选）　农村集体经济组织以及村民委员会、村民小组的成员，违反本办法第三十三条规定的，依法给予处分。
处分对象及认定核对
-/
def check_d6a105acbdd2_36 : Rule :=
  ⟨"农村集体经济组织以及村民委员会、村民小组的成员，违反本办法第三十三条规定的", "依法给予处分", .discipline⟩
theorem rule_d6a105acbdd2_36 (e : Evidence) :
    inspectCase check_d6a105acbdd2_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d6a105acbdd2_36.situation = .yes ∧ e.responseScope check_d6a105acbdd2_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d6a105acbdd2_36.branch e = .yes ∧
    e.record check_d6a105acbdd2_36.branch check_d6a105acbdd2_36.response = .yes :=
  documented_iff check_d6a105acbdd2_36 e
example : tests check_d6a105acbdd2_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十七条（节选）　设置户外广告设施、发布户外广告违反其他法律、法规的，由有关部门依照相应的法律、法规予以处罚。
处罚条件及认定核对
-/
def check_c1007b3c4dc5_27 : Rule :=
  ⟨"设置户外广告设施、发布户外广告违反其他法律、法规的", "由有关部门依照相应的法律、法规予以处罚", .impose⟩
theorem rule_c1007b3c4dc5_27 (e : Evidence) :
    inspectCase check_c1007b3c4dc5_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1007b3c4dc5_27.situation = .yes ∧ e.responseScope check_c1007b3c4dc5_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1007b3c4dc5_27.branch e = .yes ∧
    e.record check_c1007b3c4dc5_27.branch check_c1007b3c4dc5_27.response = .yes :=
  documented_iff check_c1007b3c4dc5_27 e
example : tests check_c1007b3c4dc5_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第四十八条（节选）　违反本条例规定，擅自将考古发掘中的重要发现对外公布，造成严重后果的，对负有责任的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_bd47c9e6c64a_48 : Rule :=
  ⟨"违反本条例规定，擅自将考古发掘中的重要发现对外公布，造成严重后果的", "对负有责任的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_bd47c9e6c64a_48 (e : Evidence) :
    inspectCase check_bd47c9e6c64a_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bd47c9e6c64a_48.situation = .yes ∧ e.responseScope check_bd47c9e6c64a_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bd47c9e6c64a_48.branch e = .yes ∧
    e.record check_bd47c9e6c64a_48.branch check_bd47c9e6c64a_48.response = .yes :=
  documented_iff check_bd47c9e6c64a_48 e
example : tests check_bd47c9e6c64a_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三十五条（节选）　违反本条例规定，未按法定程序擅自变更村镇规划的，对直接责任人依法给予行政处分。
处分对象及认定核对
-/
def check_c1bc5351dba3_35 : Rule :=
  ⟨"违反本条例规定，未按法定程序擅自变更村镇规划的", "对直接责任人依法给予行政处分", .discipline⟩
theorem rule_c1bc5351dba3_35 (e : Evidence) :
    inspectCase check_c1bc5351dba3_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c1bc5351dba3_35.situation = .yes ∧ e.responseScope check_c1bc5351dba3_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c1bc5351dba3_35.branch e = .yes ∧
    e.record check_c1bc5351dba3_35.branch check_c1bc5351dba3_35.response = .yes :=
  documented_iff check_c1bc5351dba3_35 e
example : tests check_c1bc5351dba3_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第四十四条（节选）　法律、法规对违反本条例规定的行为已设定处罚的，从其规定。
处理依据转引核对
-/
def check_cf7acbb8e847_44 : Rule :=
  ⟨"法律、法规对违反本条例规定的行为已设定处罚的", "从其规定", .refer⟩
theorem rule_cf7acbb8e847_44 (e : Evidence) :
    inspectCase check_cf7acbb8e847_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cf7acbb8e847_44.situation = .yes ∧ e.responseScope check_cf7acbb8e847_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cf7acbb8e847_44.branch e = .yes ∧
    e.record check_cf7acbb8e847_44.branch check_cf7acbb8e847_44.response = .yes :=
  documented_iff check_cf7acbb8e847_44 e
example : tests check_cf7acbb8e847_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第四十六条（节选）　省、设区的市人民政府标准化主管部门未依照本条例规定对其制定的标准进行编号、备案或者复审，经国务院标准化主管部门责令限期改正未及时改正的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_21da0d8f9015_46 : Rule :=
  ⟨"省、设区的市人民政府标准化主管部门未依照本条例规定对其制定的标准进行编号、备案或者复审，经国务院标准化主管部门责令限期改正未及时改正的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_21da0d8f9015_46 (e : Evidence) :
    inspectCase check_21da0d8f9015_46 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_21da0d8f9015_46.situation = .yes ∧ e.responseScope check_21da0d8f9015_46.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_21da0d8f9015_46.branch e = .yes ∧
    e.record check_21da0d8f9015_46.branch check_21da0d8f9015_46.response = .yes :=
  documented_iff check_21da0d8f9015_46 e
example : tests check_21da0d8f9015_46 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第五十三条（节选）　县级以上人民政府林业主管部门工作人员和其他国家机关工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予行政处分；造成损失的，应当依法承担赔偿责任。
追责前提及认定核对
-/
def check_793c1186639c_53 : Rule :=
  ⟨"县级以上人民政府林业主管部门工作人员和其他国家机关工作人员滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_793c1186639c_53 (e : Evidence) :
    inspectCase check_793c1186639c_53 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_793c1186639c_53.situation = .yes ∧ e.responseScope check_793c1186639c_53.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_793c1186639c_53.branch e = .yes ∧
    e.record check_793c1186639c_53.branch check_793c1186639c_53.response = .yes :=
  documented_iff check_793c1186639c_53 e
example : tests check_793c1186639c_53 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第三十五条（节选）　违反本条例规定，情节严重，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_0e237a72c83b_35 : Rule :=
  ⟨"违反本条例规定，情节严重，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_0e237a72c83b_35 (e : Evidence) :
    inspectCase check_0e237a72c83b_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0e237a72c83b_35.situation = .yes ∧ e.responseScope check_0e237a72c83b_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0e237a72c83b_35.branch e = .yes ∧
    e.record check_0e237a72c83b_35.branch check_0e237a72c83b_35.response = .yes :=
  documented_iff check_0e237a72c83b_35 e
example : tests check_0e237a72c83b_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第五十条（节选）　违反本条例规定，未经批准在河道管理范围内采砂，或者不按照河道主管机关批准的范围和作业方式在河道管理范围内采砂的，依照《江西省河道采砂管理条例》有关规定处罚。
处理依据转引核对
-/
def check_228549236539_50 : Rule :=
  ⟨"违反本条例规定，未经批准在河道管理范围内采砂，或者不按照河道主管机关批准的范围和作业方式在河道管理范围内采砂的", "依照《江西省河道采砂管理条例》有关规定处罚", .refer⟩
theorem rule_228549236539_50 (e : Evidence) :
    inspectCase check_228549236539_50 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_228549236539_50.situation = .yes ∧ e.responseScope check_228549236539_50.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_228549236539_50.branch e = .yes ∧
    e.record check_228549236539_50.branch check_228549236539_50.response = .yes :=
  documented_iff check_228549236539_50 e
example : tests check_228549236539_50 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第四十四条（节选）　违反本条例规定，运砂船舶（车辆）装运没有河道砂石采运管理单的河道砂石的，由县级以上人民政府水行政主管部门扣押违法运砂船舶（车辆），没收违法所得，并处一万元以上五万元以下罚款。
处罚条件及认定核对
-/
def check_7414f8ad09ff_44 : Rule :=
  ⟨"违反本条例规定，运砂船舶（车辆）装运没有河道砂石采运管理单的河道砂石的", "由县级以上人民政府水行政主管部门扣押违法运砂船舶（车辆），没收违法所得，并处一万元以上五万元以下罚款", .impose⟩
theorem rule_7414f8ad09ff_44 (e : Evidence) :
    inspectCase check_7414f8ad09ff_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7414f8ad09ff_44.situation = .yes ∧ e.responseScope check_7414f8ad09ff_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7414f8ad09ff_44.branch e = .yes ∧
    e.record check_7414f8ad09ff_44.branch check_7414f8ad09ff_44.response = .yes :=
  documented_iff check_7414f8ad09ff_44 e
example : tests check_7414f8ad09ff_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第五十一条（节选）　违反本条例第三十一条第二款规定，未遵守省人民政府渔业主管部门关于可垂钓方式、品种、数量等规定的，责令改正，可以按照超出规定范围的渔获物计算，处以货值金额两倍以上五倍以下罚款。
责令事项及前提核对
-/
def check_1aa3b7c3a431_51 : Rule :=
  ⟨"违反本条例第三十一条第二款规定，未遵守省人民政府渔业主管部门关于可垂钓方式、品种、数量等规定的", "责令改正，可以按照超出规定范围的渔获物计算，处以货值金额两倍以上五倍以下罚款", .rectify⟩
theorem rule_1aa3b7c3a431_51 (e : Evidence) :
    inspectCase check_1aa3b7c3a431_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1aa3b7c3a431_51.situation = .yes ∧ e.responseScope check_1aa3b7c3a431_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1aa3b7c3a431_51.branch e = .yes ∧
    e.record check_1aa3b7c3a431_51.branch check_1aa3b7c3a431_51.response = .yes :=
  documented_iff check_1aa3b7c3a431_51 e
example : tests check_1aa3b7c3a431_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第二十四条（节选）　业主大会、业主委员会作出的决定违反法律、法规的，物业所在地的市、县（区）人民政府房地产主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者撤销其决定，并通告全体业主。
责令事项及前提核对
-/
def check_6f620ce6e5e2_24 : Rule :=
  ⟨"业主大会、业主委员会作出的决定违反法律、法规的", "物业所在地的市、县（区）人民政府房地产主管部门或者街道办事处、乡镇人民政府应当责令限期改正或者撤销其决定，并通告全体业主", .rectify⟩
theorem rule_6f620ce6e5e2_24 (e : Evidence) :
    inspectCase check_6f620ce6e5e2_24 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6f620ce6e5e2_24.situation = .yes ∧ e.responseScope check_6f620ce6e5e2_24.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6f620ce6e5e2_24.branch e = .yes ∧
    e.record check_6f620ce6e5e2_24.branch check_6f620ce6e5e2_24.response = .yes :=
  documented_iff check_6f620ce6e5e2_24 e
example : tests check_6f620ce6e5e2_24 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十八条（节选）　违反本条例第十二条第一款规定，报刊、广播电视、网络等媒体未按照计划发布无偿献血公益广告，有关法律、法规有处罚规定的，依法予以处罚；没有处罚规定的，由市场监督管理、网信、新闻出版、广播电视等主管部门责令改正，拒不改正的，给予通报批评。
处罚条件及认定核对
-/
def check_4cf6228e3d8f_38 : Rule :=
  ⟨"违反本条例第十二条第一款规定，报刊、广播电视、网络等媒体未按照计划发布无偿献血公益广告，有关法律、法规有处罚规定的", "依法予以处罚", .impose⟩
theorem rule_4cf6228e3d8f_38 (e : Evidence) :
    inspectCase check_4cf6228e3d8f_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4cf6228e3d8f_38.situation = .yes ∧ e.responseScope check_4cf6228e3d8f_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4cf6228e3d8f_38.branch e = .yes ∧
    e.record check_4cf6228e3d8f_38.branch check_4cf6228e3d8f_38.response = .yes :=
  documented_iff check_4cf6228e3d8f_38 e
example : tests check_4cf6228e3d8f_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七十二条（节选）　违反本条例，未取得采矿许可证擅自采矿的，由县级以上人民政府地质矿产主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处违法所得百分之二十以上百分之五十以下的罚款。
责令事项及前提核对
-/
def check_bf45389dc0e3_72 : Rule :=
  ⟨"违反本条例，未取得采矿许可证擅自采矿的", "由县级以上人民政府地质矿产主管部门责令停止开采、赔偿损失，没收采出的矿产品和违法所得，可以并处违法所得百分之二十以上百分之五十以下的罚款", .rectify⟩
theorem rule_bf45389dc0e3_72 (e : Evidence) :
    inspectCase check_bf45389dc0e3_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf45389dc0e3_72.situation = .yes ∧ e.responseScope check_bf45389dc0e3_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf45389dc0e3_72.branch e = .yes ∧
    e.record check_bf45389dc0e3_72.branch check_bf45389dc0e3_72.response = .yes :=
  documented_iff check_bf45389dc0e3_72 e
example : tests check_bf45389dc0e3_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七十九条（节选）　违反本条例的行为，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_bf45389dc0e3_79 : Rule :=
  ⟨"违反本条例的行为，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_bf45389dc0e3_79 (e : Evidence) :
    inspectCase check_bf45389dc0e3_79 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bf45389dc0e3_79.situation = .yes ∧ e.responseScope check_bf45389dc0e3_79.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bf45389dc0e3_79.branch e = .yes ∧
    e.record check_bf45389dc0e3_79.branch check_bf45389dc0e3_79.response = .yes :=
  documented_iff check_bf45389dc0e3_79 e
example : tests check_bf45389dc0e3_79 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省税费保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32d6db084433
原文节选
第四十八条（节选）　违反本条例规定，超越权限制定税收优惠政策的，应当依法撤销，由本级人民政府或者上级主管部门追究主要负责人的责任。
追责前提及认定核对
-/
def check_10edd4804f41_48 : Rule :=
  ⟨"违反本条例规定，超越权限制定税收优惠政策的", "应当依法撤销，由本级人民政府或者上级主管部门追究主要负责人的责任", .liability⟩
theorem rule_10edd4804f41_48 (e : Evidence) :
    inspectCase check_10edd4804f41_48 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_10edd4804f41_48.situation = .yes ∧ e.responseScope check_10edd4804f41_48.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_10edd4804f41_48.branch e = .yes ∧
    e.record check_10edd4804f41_48.branch check_10edd4804f41_48.response = .yes :=
  documented_iff check_10edd4804f41_48 e
example : tests check_10edd4804f41_48 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第五十一条（节选）　违反国家有关财务会计制度，在法定的会计账册以外另立会计账册，对资产负债表或者财产清单作虚假记载的，依照《中华人民共和国会计法》的有关规定进行处罚。
处理依据转引核对
-/
def check_05dc7d1961b0_51 : Rule :=
  ⟨"违反国家有关财务会计制度，在法定的会计账册以外另立会计账册，对资产负债表或者财产清单作虚假记载的", "依照《中华人民共和国会计法》的有关规定进行处罚", .refer⟩
theorem rule_05dc7d1961b0_51 (e : Evidence) :
    inspectCase check_05dc7d1961b0_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_05dc7d1961b0_51.situation = .yes ∧ e.responseScope check_05dc7d1961b0_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_05dc7d1961b0_51.branch e = .yes ∧
    e.record check_05dc7d1961b0_51.branch check_05dc7d1961b0_51.response = .yes :=
  documented_iff check_05dc7d1961b0_51 e
example : tests check_05dc7d1961b0_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第三十一条（节选）　行政执法机关及其工作人员拒绝、阻挠行政执法监督，或者拒不执行行政执法监督决定的，对负有责任的领导人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_a6f93a69e05a_31 : Rule :=
  ⟨"行政执法机关及其工作人员拒绝、阻挠行政执法监督，或者拒不执行行政执法监督决定的", "对负有责任的领导人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_a6f93a69e05a_31 (e : Evidence) :
    inspectCase check_a6f93a69e05a_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a6f93a69e05a_31.situation = .yes ∧ e.responseScope check_a6f93a69e05a_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a6f93a69e05a_31.branch e = .yes ∧
    e.record check_a6f93a69e05a_31.branch check_a6f93a69e05a_31.response = .yes :=
  documented_iff check_a6f93a69e05a_31 e
example : tests check_a6f93a69e05a_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第三十一条（节选）　违反本条例第十条第一项、第四项规定之一的，依法没收计量器具和违法所得，可并处二百元以上二千元以下罚款。
处罚条件及认定核对
-/
def check_43fb2cfbb66b_31 : Rule :=
  ⟨"违反本条例第十条第一项、第四项规定之一的", "依法没收计量器具和违法所得，可并处二百元以上二千元以下罚款", .impose⟩
theorem rule_43fb2cfbb66b_31 (e : Evidence) :
    inspectCase check_43fb2cfbb66b_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43fb2cfbb66b_31.situation = .yes ∧ e.responseScope check_43fb2cfbb66b_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43fb2cfbb66b_31.branch e = .yes ∧
    e.record check_43fb2cfbb66b_31.branch check_43fb2cfbb66b_31.response = .yes :=
  documented_iff check_43fb2cfbb66b_31 e
example : tests check_43fb2cfbb66b_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第三十八条（节选）　违反本条例第二十条规定的，由其主管部门对责任人给予处分；给送检用户造成损失的，应当依法承担赔偿责任。
处分对象及认定核对
-/
def check_43fb2cfbb66b_38 : Rule :=
  ⟨"违反本条例第二十条规定的", "由其主管部门对责任人给予处分", .discipline⟩
theorem rule_43fb2cfbb66b_38 (e : Evidence) :
    inspectCase check_43fb2cfbb66b_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43fb2cfbb66b_38.situation = .yes ∧ e.responseScope check_43fb2cfbb66b_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43fb2cfbb66b_38.branch e = .yes ∧
    e.record check_43fb2cfbb66b_38.branch check_43fb2cfbb66b_38.response = .yes :=
  documented_iff check_43fb2cfbb66b_38 e
example : tests check_43fb2cfbb66b_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省财政监督条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d993d61f0799
原文节选
第二十九条（节选）　违反本条例第十六条规定，拒绝、阻挠、拖延财政监督检查或者拒不提供财政监督检查有关资料的，由县级以上人民政府财政主管部门责令限期改正。
责令事项及前提核对
-/
def check_423aa4a7cf33_29 : Rule :=
  ⟨"违反本条例第十六条规定，拒绝、阻挠、拖延财政监督检查或者拒不提供财政监督检查有关资料的", "由县级以上人民政府财政主管部门责令限期改正", .rectify⟩
theorem rule_423aa4a7cf33_29 (e : Evidence) :
    inspectCase check_423aa4a7cf33_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_423aa4a7cf33_29.situation = .yes ∧ e.responseScope check_423aa4a7cf33_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_423aa4a7cf33_29.branch e = .yes ∧
    e.record check_423aa4a7cf33_29.branch check_423aa4a7cf33_29.response = .yes :=
  documented_iff check_423aa4a7cf33_29 e
example : tests check_423aa4a7cf33_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第三十四条（节选）　违反本条例的规定，构成犯罪的，依法追究刑事责任。
追责前提及认定核对
-/
def check_2df9c29578e6_34 : Rule :=
  ⟨"违反本条例的规定，构成犯罪的", "依法追究刑事责任", .liability⟩
theorem rule_2df9c29578e6_34 (e : Evidence) :
    inspectCase check_2df9c29578e6_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2df9c29578e6_34.situation = .yes ∧ e.responseScope check_2df9c29578e6_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2df9c29578e6_34.branch e = .yes ∧
    e.record check_2df9c29578e6_34.branch check_2df9c29578e6_34.response = .yes :=
  documented_iff check_2df9c29578e6_34 e
example : tests check_2df9c29578e6_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第五十五条（节选）　违反本条例规定的其他违法行为，按照有关法律、法规的规定处罚。
处理依据转引核对
-/
def check_16f0dc247c9c_55 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "按照有关法律、法规的规定处罚", .refer⟩
theorem rule_16f0dc247c9c_55 (e : Evidence) :
    inspectCase check_16f0dc247c9c_55 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_16f0dc247c9c_55.situation = .yes ∧ e.responseScope check_16f0dc247c9c_55.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_16f0dc247c9c_55.branch e = .yes ∧
    e.record check_16f0dc247c9c_55.branch check_16f0dc247c9c_55.response = .yes :=
  documented_iff check_16f0dc247c9c_55 e
example : tests check_16f0dc247c9c_55 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十六条（节选）　对各级人民政府及有关部门违反本条例的，责令改正；对负有直接责任的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_3bed69c150c6_56 : Rule :=
  ⟨"对各级人民政府及有关部门违反本条例的", "责令改正", .rectify⟩
theorem rule_3bed69c150c6_56 (e : Evidence) :
    inspectCase check_3bed69c150c6_56 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bed69c150c6_56.situation = .yes ∧ e.responseScope check_3bed69c150c6_56.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bed69c150c6_56.branch e = .yes ∧
    e.record check_3bed69c150c6_56.branch check_3bed69c150c6_56.response = .yes :=
  documented_iff check_3bed69c150c6_56 e
example : tests check_3bed69c150c6_56 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第四十三条（节选）　对本条例未作出法律责任规定的其他违法行为，按照有关法律、法规的规定追究法律责任。
处理依据转引核对
-/
def check_f49e4e0b1b01_43 : Rule :=
  ⟨"对本条例未作出法律责任规定的其他违法行为", "按照有关法律、法规的规定追究法律责任", .refer⟩
theorem rule_f49e4e0b1b01_43 (e : Evidence) :
    inspectCase check_f49e4e0b1b01_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f49e4e0b1b01_43.situation = .yes ∧ e.responseScope check_f49e4e0b1b01_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f49e4e0b1b01_43.branch e = .yes ∧
    e.record check_f49e4e0b1b01_43.branch check_f49e4e0b1b01_43.response = .yes :=
  documented_iff check_f49e4e0b1b01_43 e
example : tests check_f49e4e0b1b01_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
