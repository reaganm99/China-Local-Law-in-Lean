import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十五条（节选）　以欺骗手段违法提取本人住房公积金账户内的存储余额的，管理中心应当责令限期退回违法所提款额，并可以处违法所提款额百分之十以下的罚款。
明示条件分句·处罚条件及认定核对
-/
def check_3bb4f3e4859a_45 : Rule :=
  ⟨"以欺骗手段违法提取本人住房公积金账户内的存储余额的", "管理中心应当责令限期退回违法所提款额，并可以处违法所提款额百分之十以下的罚款", .impose⟩
theorem rule_3bb4f3e4859a_45 (e : Evidence) :
    inspectCase check_3bb4f3e4859a_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3bb4f3e4859a_45.situation = .yes ∧ e.responseScope check_3bb4f3e4859a_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3bb4f3e4859a_45.branch e = .yes ∧
    e.record check_3bb4f3e4859a_45.branch check_3bb4f3e4859a_45.response = .yes :=
  documented_iff check_3bb4f3e4859a_45 e
example : tests check_3bb4f3e4859a_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三十条（节选）　违反本条例规定，造成公路路产损失的，交通部门除给予行政处罚外，有权责令其修复或者赔偿损失。
明示条件分句·处罚条件及认定核对
-/
def check_62b28c224f87_30 : Rule :=
  ⟨"违反本条例规定，造成公路路产损失的", "交通部门除给予行政处罚外，有权责令其修复或者赔偿损失", .impose⟩
theorem rule_62b28c224f87_30 (e : Evidence) :
    inspectCase check_62b28c224f87_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_62b28c224f87_30.situation = .yes ∧ e.responseScope check_62b28c224f87_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_62b28c224f87_30.branch e = .yes ∧
    e.record check_62b28c224f87_30.branch check_62b28c224f87_30.response = .yes :=
  documented_iff check_62b28c224f87_30 e
example : tests check_62b28c224f87_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市城市道路设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288dfc9a4456
原文节选
第三十三条（节选）　违反本条例规定，造成城市道路设施损坏的，城市道路设施行政主管部门除给予行政处罚外，有权责令其修复或者赔偿损失。
明示条件分句·处罚条件及认定核对
-/
def check_bb4c8abab332_33 : Rule :=
  ⟨"违反本条例规定，造成城市道路设施损坏的", "城市道路设施行政主管部门除给予行政处罚外，有权责令其修复或者赔偿损失", .impose⟩
theorem rule_bb4c8abab332_33 (e : Evidence) :
    inspectCase check_bb4c8abab332_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb4c8abab332_33.situation = .yes ∧ e.responseScope check_bb4c8abab332_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb4c8abab332_33.branch e = .yes ∧
    e.record check_bb4c8abab332_33.branch check_bb4c8abab332_33.response = .yes :=
  documented_iff check_bb4c8abab332_33 e
example : tests check_bb4c8abab332_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十一条（节选）　弄虚作假骗取见义勇为奖励和保护的，经原确认机关核实，报请原批准机关撤销其荣誉称号，追回其所获奖励及其他相关的经济利益，依法追究相关单位和个人的法律责任。
明示条件分句·追责前提及认定核对
-/
def check_7f7dfbdd987e_41 : Rule :=
  ⟨"弄虚作假骗取见义勇为奖励和保护的", "经原确认机关核实，报请原批准机关撤销其荣誉称号，追回其所获奖励及其他相关的经济利益，依法追究相关单位和个人的法律责任", .liability⟩
theorem rule_7f7dfbdd987e_41 (e : Evidence) :
    inspectCase check_7f7dfbdd987e_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f7dfbdd987e_41.situation = .yes ∧ e.responseScope check_7f7dfbdd987e_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f7dfbdd987e_41.branch e = .yes ∧
    e.record check_7f7dfbdd987e_41.branch check_7f7dfbdd987e_41.response = .yes :=
  documented_iff check_7f7dfbdd987e_41 e
example : tests check_7f7dfbdd987e_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第四十三条（节选）　受益人拒绝提供、未如实提供见义勇为证明材料，或者否认、捏造事实，诬告陷害见义勇为人员的，公安机关可以予以训诫或者责令公开赔礼道歉，依法追究其法律责任。
明示条件分句·追责前提及认定核对
-/
def check_7f7dfbdd987e_43 : Rule :=
  ⟨"受益人拒绝提供、未如实提供见义勇为证明材料，或者否认、捏造事实，诬告陷害见义勇为人员的", "公安机关可以予以训诫或者责令公开赔礼道歉，依法追究其法律责任", .liability⟩
theorem rule_7f7dfbdd987e_43 (e : Evidence) :
    inspectCase check_7f7dfbdd987e_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7f7dfbdd987e_43.situation = .yes ∧ e.responseScope check_7f7dfbdd987e_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7f7dfbdd987e_43.branch e = .yes ∧
    e.record check_7f7dfbdd987e_43.branch check_7f7dfbdd987e_43.response = .yes :=
  documented_iff check_7f7dfbdd987e_43 e
example : tests check_7f7dfbdd987e_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第六十一条（节选）　学校、科研院所、医疗卫生机构未依法履行本条例规定的危险物品安全管理职责的，由有关部门按程序报送主管部门，并依据职权责令限期改正，予以通报批评；
明示条件分句·责令事项及前提核对
-/
def check_6ccc1caf355f_61 : Rule :=
  ⟨"学校、科研院所、医疗卫生机构未依法履行本条例规定的危险物品安全管理职责的", "由有关部门按程序报送主管部门，并依据职权责令限期改正，予以通报批评", .rectify⟩
theorem rule_6ccc1caf355f_61 (e : Evidence) :
    inspectCase check_6ccc1caf355f_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ccc1caf355f_61.situation = .yes ∧ e.responseScope check_6ccc1caf355f_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ccc1caf355f_61.branch e = .yes ∧
    e.record check_6ccc1caf355f_61.branch check_6ccc1caf355f_61.response = .yes :=
  documented_iff check_6ccc1caf355f_61 e
example : tests check_6ccc1caf355f_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第六十五条（节选）　房屋使用安全责任人违反本条例第二十七条第三款规定，拒绝或者拖延履行危险房屋治理责任的，由区房屋安全行政主管部门责令限期治理；
明示条件分句·责令事项及前提核对
-/
def check_6d2f56e34b06_65 : Rule :=
  ⟨"房屋使用安全责任人违反本条例第二十七条第三款规定，拒绝或者拖延履行危险房屋治理责任的", "由区房屋安全行政主管部门责令限期治理", .rectify⟩
theorem rule_6d2f56e34b06_65 (e : Evidence) :
    inspectCase check_6d2f56e34b06_65 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6d2f56e34b06_65.situation = .yes ∧ e.responseScope check_6d2f56e34b06_65.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6d2f56e34b06_65.branch e = .yes ∧
    e.record check_6d2f56e34b06_65.branch check_6d2f56e34b06_65.response = .yes :=
  documented_iff check_6d2f56e34b06_65 e
example : tests check_6d2f56e34b06_65 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第六十四条（节选）　新闻媒体违反本条例第三十六条规定，公布受害未成年人身份信息的，由文化广电新闻出版行政主管部门予以警告，责令改正；
明示条件分句·处罚条件及认定核对
-/
def check_5e2eff7eb2ce_64 : Rule :=
  ⟨"新闻媒体违反本条例第三十六条规定，公布受害未成年人身份信息的", "由文化广电新闻出版行政主管部门予以警告，责令改正", .impose⟩
theorem rule_5e2eff7eb2ce_64 (e : Evidence) :
    inspectCase check_5e2eff7eb2ce_64 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5e2eff7eb2ce_64.situation = .yes ∧ e.responseScope check_5e2eff7eb2ce_64.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5e2eff7eb2ce_64.branch e = .yes ∧
    e.record check_5e2eff7eb2ce_64.branch check_5e2eff7eb2ce_64.response = .yes :=
  documented_iff check_5e2eff7eb2ce_64 e
example : tests check_5e2eff7eb2ce_64 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第五十四条（节选）　违反本条例第二十六条第一款规定，用人单位未缴纳残疾人就业保障金的，由有关行政主管部门给予警告，责令限期缴纳；
明示条件分句·处罚条件及认定核对
-/
def check_b6dd69a2af10_54 : Rule :=
  ⟨"违反本条例第二十六条第一款规定，用人单位未缴纳残疾人就业保障金的", "由有关行政主管部门给予警告，责令限期缴纳", .impose⟩
theorem rule_b6dd69a2af10_54 (e : Evidence) :
    inspectCase check_b6dd69a2af10_54 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b6dd69a2af10_54.situation = .yes ∧ e.responseScope check_b6dd69a2af10_54.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b6dd69a2af10_54.branch e = .yes ∧
    e.record check_b6dd69a2af10_54.branch check_b6dd69a2af10_54.response = .yes :=
  documented_iff check_b6dd69a2af10_54 e
example : tests check_b6dd69a2af10_54 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市汤山旅游资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff7f51165b7
原文节选
第四十一条（节选）　违反本条例规定，刻划、涂污或者以其他方式故意损坏文物尚不严重的，由公安机关处以警告或者二百元以下罚款。
明示条件分句·处罚条件及认定核对
-/
def check_4e05b612cca1_41 : Rule :=
  ⟨"违反本条例规定，刻划、涂污或者以其他方式故意损坏文物尚不严重的", "由公安机关处以警告或者二百元以下罚款", .impose⟩
theorem rule_4e05b612cca1_41 (e : Evidence) :
    inspectCase check_4e05b612cca1_41 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4e05b612cca1_41.situation = .yes ∧ e.responseScope check_4e05b612cca1_41.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4e05b612cca1_41.branch e = .yes ∧
    e.record check_4e05b612cca1_41.branch check_4e05b612cca1_41.response = .yes :=
  documented_iff check_4e05b612cca1_41 e
example : tests check_4e05b612cca1_41 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第四十二条（节选）　违反本条例第十二条第二款、第十九条第一款规定，流动人口、负责采集信息的单位或者个人故意提供虚假流动人口信息的，由公安机关责令改正，并按照虚假报送人数处以每人二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_7554387f4172_42 : Rule :=
  ⟨"违反本条例第十二条第二款、第十九条第一款规定，流动人口、负责采集信息的单位或者个人故意提供虚假流动人口信息的", "由公安机关责令改正，并按照虚假报送人数处以每人二百元罚款", .impose⟩
theorem rule_7554387f4172_42 (e : Evidence) :
    inspectCase check_7554387f4172_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7554387f4172_42.situation = .yes ∧ e.responseScope check_7554387f4172_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7554387f4172_42.branch e = .yes ∧
    e.record check_7554387f4172_42.branch check_7554387f4172_42.response = .yes :=
  documented_iff check_7554387f4172_42 e
example : tests check_7554387f4172_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《南京市航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c78cd00866
原文节选
第四十九条（节选）　当事人违反法律、法规和本条例规定，逾期不清除违法设施和物品，或者逾期拒不拆除违法建筑物的，按照《中华人民共和国行政强制法》的规定实施代履行或者申请人民法院强制执行，相关费用由违法行为人承担。
明示条件分句·处理依据转引核对
-/
def check_24d951f38b16_49 : Rule :=
  ⟨"当事人违反法律、法规和本条例规定，逾期不清除违法设施和物品，或者逾期拒不拆除违法建筑物的", "按照《中华人民共和国行政强制法》的规定实施代履行或者申请人民法院强制执行，相关费用由违法行为人承担", .refer⟩
theorem rule_24d951f38b16_49 (e : Evidence) :
    inspectCase check_24d951f38b16_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_24d951f38b16_49.situation = .yes ∧ e.responseScope check_24d951f38b16_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_24d951f38b16_49.branch e = .yes ∧
    e.record check_24d951f38b16_49.branch check_24d951f38b16_49.response = .yes :=
  documented_iff check_24d951f38b16_49 e
example : tests check_24d951f38b16_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
