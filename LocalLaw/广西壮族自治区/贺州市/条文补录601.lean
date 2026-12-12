import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十四条（节选）　停车场设计方案不符合配建标准的，市城乡规划主管部门不得核发建设工程规划许可证；
分句条件禁止
-/
def check_ba7e7447f6be_14 : Branch := ⟨.b, "停车场设计方案不符合配建标准的", "市城乡规划主管部门", "核发建设工程规划许可证", ""⟩
theorem rule_ba7e7447f6be_14 (e) :
    evaluate check_ba7e7447f6be_14 e = .opposed ↔ Violated check_ba7e7447f6be_14 e :=
  conflict_iff _ _
example : tests check_ba7e7447f6be_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十五条（节选）　确需改动的，应当报原审批部门批准。
分句条件义务
-/
def check_ba7e7447f6be_15 : Branch := ⟨.d, "确需改动的", "", "报原审批部门批准", ""⟩
theorem rule_ba7e7447f6be_15 (e) :
    evaluate check_ba7e7447f6be_15 e = .opposed ↔ Violated check_ba7e7447f6be_15 e :=
  conflict_iff _ _
example : tests check_ba7e7447f6be_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第十九条（节选）　改变建筑物使用性质的，应当依法报城乡规划主管部门批准，并按照改变使用性质后的规划设计标准和配建标准配建停车位。
条件下的两项义务
-/
def check_ba7e7447f6be_19 : Branch := ⟨.dd, "改变建筑物使用性质的", "", "依法报城乡规划主管部门批准", "按照改变使用性质后的规划设计标准和配建标准配建停车位"⟩
theorem rule_ba7e7447f6be_19 (e) :
    evaluate check_ba7e7447f6be_19 e = .opposed ↔ Violated check_ba7e7447f6be_19 e :=
  conflict_iff _ _
example : tests check_ba7e7447f6be_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c7123d0009a
原文节选
第四十条（节选）　举行重大活动或者发生突发性公共事件时，道路停车泊位经营者应当按照市公安机关交通管理部门的要求，暂停道路停车泊位的经营。
分句条件义务
-/
def check_ba7e7447f6be_40 : Branch := ⟨.d, "举行重大活动或者发生突发性公共事件时", "道路停车泊位经营者", "按照市公安机关交通管理部门的要求，暂停道路停车泊位的经营", ""⟩
theorem rule_ba7e7447f6be_40 (e) :
    evaluate check_ba7e7447f6be_40 e = .opposed ↔ Violated check_ba7e7447f6be_40 e :=
  conflict_iff _ _
example : tests check_ba7e7447f6be_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第六条（节选）　市、县（区）人民政府在新城区建设和旧城区改造时，应当将农贸市场作为公共服务配套设施进行规划，保障农贸市场用地需求。
分句条件义务
-/
def check_70c63090629f_6 : Branch := ⟨.d, "市、县（区）人民政府在新城区建设和旧城区改造时", "", "将农贸市场作为公共服务配套设施进行规划，保障农贸市场用地需求", ""⟩
theorem rule_70c63090629f_6 (e) :
    evaluate check_70c63090629f_6 e = .opposed ↔ Violated check_70c63090629f_6 e :=
  conflict_iff _ _
example : tests check_70c63090629f_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第十七条（节选）　农贸市场转让的，应当依法办理变更登记手续；
分句条件义务
-/
def check_70c63090629f_17 : Branch := ⟨.d, "农贸市场转让的", "", "依法办理变更登记手续", ""⟩
theorem rule_70c63090629f_17 (e) :
    evaluate check_70c63090629f_17 e = .opposed ↔ Violated check_70c63090629f_17 e :=
  conflict_iff _ _
example : tests check_70c63090629f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6d20a144b3e
原文节选
第二十三条（节选）　车辆临时进入农贸市场装卸货物的，应当经市场经营管理者同意，并在规定的时间和区域进行装卸；
条件下的两项义务
-/
def check_70c63090629f_23 : Branch := ⟨.dd, "车辆临时进入农贸市场装卸货物的", "", "经市场经营管理者同意", "在规定的时间和区域进行装卸"⟩
theorem rule_70c63090629f_23 (e) :
    evaluate check_70c63090629f_23 e = .opposed ↔ Violated check_70c63090629f_23 e :=
  conflict_iff _ _
example : tests check_70c63090629f_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十六条（节选）　历史建筑依法鉴定为危险房屋的，保护责任人应当根据鉴定报告，及时采取加固、修缮等保护措施。
分句条件义务
-/
def check_cea88217bc4f_36 : Branch := ⟨.d, "历史建筑依法鉴定为危险房屋的", "保护责任人", "根据鉴定报告，及时采取加固、修缮等保护措施", ""⟩
theorem rule_cea88217bc4f_36 (e) :
    evaluate check_cea88217bc4f_36 e = .opposed ↔ Violated check_cea88217bc4f_36 e :=
  conflict_iff _ _
example : tests check_cea88217bc4f_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十七条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当经市、县（区）住房城乡建设主管部门会同同级文物行政主管部门批准，并依照有关法律、法规的规定办理相关手续。
条件下的两项义务
-/
def check_cea88217bc4f_37 : Branch := ⟨.dd, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "经市、县（区）住房城乡建设主管部门会同同级文物行政主管部门批准", "依照有关法律、法规的规定办理相关手续"⟩
theorem rule_cea88217bc4f_37 (e) :
    evaluate check_cea88217bc4f_37 e = .opposed ↔ Violated check_cea88217bc4f_37 e :=
  conflict_iff _ _
example : tests check_cea88217bc4f_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十八条（节选）　在历史建筑上设置招牌、景观照明、空调外机、遮雨（阳）篷等外部设施的，应当符合历史建筑保护图则的要求，并与历史建筑的外部风貌相协调。
条件下的两项义务
-/
def check_cea88217bc4f_38 : Branch := ⟨.dd, "在历史建筑上设置招牌、景观照明、空调外机、遮雨（阳）篷等外部设施的", "", "符合历史建筑保护图则的要求", "与历史建筑的外部风貌相协调"⟩
theorem rule_cea88217bc4f_38 (e) :
    evaluate check_cea88217bc4f_38 e = .opposed ↔ Violated check_cea88217bc4f_38 e :=
  conflict_iff _ _
example : tests check_cea88217bc4f_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十一条（节选）　市人民政府自然资源主管部门组织编制控制性详细规划时，应当按照地下管线综合规划以及相关专项规划，明确地下管线的控制性要求。
分句条件义务
-/
def check_aff1c7d77bbf_11 : Branch := ⟨.d, "市人民政府自然资源主管部门组织编制控制性详细规划时", "", "按照地下管线综合规划以及相关专项规划，明确地下管线的控制性要求", ""⟩
theorem rule_aff1c7d77bbf_11 (e) :
    evaluate check_aff1c7d77bbf_11 e = .opposed ↔ Violated check_aff1c7d77bbf_11 e :=
  conflict_iff _ _
example : tests check_aff1c7d77bbf_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十二条（节选）　地下管线工程建设单位应当按照规划核准的地下管线走向、埋深等要求进行建设，不得擅自变更。
义务与禁止
-/
def check_aff1c7d77bbf_12 : Branch := ⟨.db, "", "地下管线工程建设单位", "按照规划核准的地下管线走向、埋深等要求进行建设", "擅自变更"⟩
theorem rule_aff1c7d77bbf_12 (e) :
    evaluate check_aff1c7d77bbf_12 e = .opposed ↔ Violated check_aff1c7d77bbf_12 e :=
  conflict_iff _ _
example : tests check_aff1c7d77bbf_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第十六条（节选）　地下管线工程竣工后，地下管线工程建设单位应当向市人民政府自然资源主管部门提交管线工程测量数据和工程测量图等资料，申请规划核实。
分句条件义务
-/
def check_aff1c7d77bbf_16 : Branch := ⟨.d, "地下管线工程竣工后", "地下管线工程建设单位", "向市人民政府自然资源主管部门提交管线工程测量数据和工程测量图等资料，申请规划核实", ""⟩
theorem rule_aff1c7d77bbf_16 (e) :
    evaluate check_aff1c7d77bbf_16 e = .opposed ↔ Violated check_aff1c7d77bbf_16 e :=
  conflict_iff _ _
example : tests check_aff1c7d77bbf_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第二十八条（节选）　地下管线工程竣工后，地下管线工程建设单位应当依法组织竣工验收；
分句条件义务
-/
def check_aff1c7d77bbf_28 : Branch := ⟨.d, "地下管线工程竣工后", "地下管线工程建设单位", "依法组织竣工验收", ""⟩
theorem rule_aff1c7d77bbf_28 (e) :
    evaluate check_aff1c7d77bbf_28 e = .opposed ↔ Violated check_aff1c7d77bbf_28 e :=
  conflict_iff _ _
example : tests check_aff1c7d77bbf_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第三十二条（节选）　确需迁移、变更的，应当依法办理相关手续。
分句条件义务
-/
def check_aff1c7d77bbf_32 : Branch := ⟨.d, "确需迁移、变更的", "", "依法办理相关手续", ""⟩
theorem rule_aff1c7d77bbf_32 (e) :
    evaluate check_aff1c7d77bbf_32 e = .opposed ↔ Violated check_aff1c7d77bbf_32 e :=
  conflict_iff _ _
example : tests check_aff1c7d77bbf_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第三十八条（节选）　因迁移、改动、废弃等情形造成地下管线的位置、走向、埋深、材质、使用状况等属性信息发生变化的，管线单位应当自变化之日起一个月内向城建档案管理主管部门报送变化信息，并移交相关资料。
条件下的两项义务
-/
def check_aff1c7d77bbf_38 : Branch := ⟨.dd, "因迁移、改动、废弃等情形造成地下管线的位置、走向、埋深、材质、使用状况等属性信息发生变化的", "管线单位", "自变化之日起一个月内向城建档案管理主管部门报送变化信息", "移交相关资料"⟩
theorem rule_aff1c7d77bbf_38 (e) :
    evaluate check_aff1c7d77bbf_38 e = .opposed ↔ Violated check_aff1c7d77bbf_38 e :=
  conflict_iff _ _
example : tests check_aff1c7d77bbf_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436c34445fd6
原文节选
第十四条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_0905b5692c5c_14 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_0905b5692c5c_14 (e) :
    evaluate check_0905b5692c5c_14 e = .opposed ↔ Violated check_0905b5692c5c_14 e :=
  conflict_iff _ _
example : tests check_0905b5692c5c_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第九条（节选）　以租赁方式使用采矿用地的，应当遵守依法、自愿、公平、诚实信用原则，不得以非法手段胁迫或者阻碍采矿用地租赁。
条件下的义务与禁止
-/
def check_611785c54e3e_9 : Branch := ⟨.db, "以租赁方式使用采矿用地的", "", "遵守依法、自愿、公平、诚实信用原则", "以非法手段胁迫或者阻碍采矿用地租赁"⟩
theorem rule_611785c54e3e_9 (e) :
    evaluate check_611785c54e3e_9 e = .opposed ↔ Violated check_611785c54e3e_9 e :=
  conflict_iff _ _
example : tests check_611785c54e3e_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第六条（节选）　发现露天焚烧秸秆违法行为的，应当及时劝阻和制止，并向生态环境主管部门和乡镇人民政府、街道办事处报告。
条件下的两项义务
-/
def check_40c11a770837_6 : Branch := ⟨.dd, "发现露天焚烧秸秆违法行为的", "", "及时劝阻和制止", "向生态环境主管部门和乡镇人民政府、街道办事处报告"⟩
theorem rule_40c11a770837_6 (e) :
    evaluate check_40c11a770837_6 e = .opposed ↔ Violated check_40c11a770837_6 e :=
  conflict_iff _ _
example : tests check_40c11a770837_6 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f09ab1870bc6
原文节选
第十一条（节选）　居民委员会、村民委员会、物业服务人在本区域内发现涉嫌违法建设的，应当予以劝阻，并及时报告防控查处机关。
条件下的两项义务
-/
def check_feb7e2f8412a_11 : Branch := ⟨.dd, "居民委员会、村民委员会、物业服务人在本区域内发现涉嫌违法建设的", "", "予以劝阻", "及时报告防控查处机关"⟩
theorem rule_feb7e2f8412a_11 (e) :
    evaluate check_feb7e2f8412a_11 e = .opposed ↔ Violated check_feb7e2f8412a_11 e :=
  conflict_iff _ _
example : tests check_feb7e2f8412a_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第二十二条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_e6f6df3e5137_22 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_e6f6df3e5137_22 (e) :
    evaluate check_e6f6df3e5137_22 e = .opposed ↔ Violated check_e6f6df3e5137_22 e :=
  conflict_iff _ _
example : tests check_e6f6df3e5137_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第二十三条（节选）　劝阻无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_e6f6df3e5137_23 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关报告", ""⟩
theorem rule_e6f6df3e5137_23 (e) :
    evaluate check_e6f6df3e5137_23 e = .opposed ↔ Violated check_e6f6df3e5137_23 e :=
  conflict_iff _ _
example : tests check_e6f6df3e5137_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
