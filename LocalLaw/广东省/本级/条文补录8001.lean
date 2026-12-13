import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第六十三条（节选）　除法律、行政法规另有规定外，政府及其部门不得对自贸试验区内的企业开展评比考核活动。
另有规定例外核对
-/
def check_15853e7aa7af_63 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，政府及其部门不得对自贸试验区内的企业开展评比考核活动", .law, [.administrative], false⟩
theorem rule_15853e7aa7af_63 (e : Evidence) :
    review check_15853e7aa7af_63 e = branch check_15853e7aa7af_63 ↔ matched check_15853e7aa7af_63 e :=
  branch_iff check_15853e7aa7af_63 e
example : tests check_15853e7aa7af_63 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a4905d0c1738f
原文节选
第八条（节选）　当事人另有约定的从其约定。
另有约定援引核对
-/
def check_4180d4cc159d_8 : Rule :=
  ⟨"", "当事人另有约定", "的从其约定", .agreement, [], true⟩
theorem rule_4180d4cc159d_8 (e : Evidence) :
    review check_4180d4cc159d_8 e = branch check_4180d4cc159d_8 ↔ matched check_4180d4cc159d_8 e :=
  branch_iff check_4180d4cc159d_8 e
example : tests check_4180d4cc159d_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第二十六条（节选）　对依法设立的自由贸易试验区、开发区、产业园区等特定地区用人单位的劳动保障监察，有管辖权的人力资源社会保障行政部门可以依法委托特定地区符合劳动保障监察执法条件的组织实施，法律、法规另有规定的，从其规定。
另有规定援引核对
-/
def check_65bb8addd3c0_26 : Rule :=
  ⟨"对依法设立的自由贸易试验区、开发区、产业园区等特定地区用人单位的劳动保障监察，有管辖权的人力资源社会保障行政部门可以依法委托特定地区符合劳动保障监察执法条件的组织实施，", "法律、法规另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_65bb8addd3c0_26 (e : Evidence) :
    review check_65bb8addd3c0_26 e = branch check_65bb8addd3c0_26 ↔ matched check_65bb8addd3c0_26 e :=
  branch_iff check_65bb8addd3c0_26 e
example : tests check_65bb8addd3c0_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第二条（节选）　法律、法规对慈善组织、慈善捐赠活动有规定的，依照其规定。
另有规定援引核对
-/
def check_6653551a691d_2 : Rule :=
  ⟨"", "法律、法规对慈善组织、慈善捐赠活动有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_6653551a691d_2 (e : Evidence) :
    review check_6653551a691d_2 e = branch check_6653551a691d_2 ↔ matched check_6653551a691d_2 e :=
  branch_iff check_6653551a691d_2 e
example : tests check_6653551a691d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三十七条（节选）　记录可以采取笔记、录音、录像、拍照等方式，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_30a0141263f9_37 : Rule :=
  ⟨"记录可以采取笔记、录音、录像、拍照等方式，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_30a0141263f9_37 (e : Evidence) :
    review check_30a0141263f9_37 e = branch check_30a0141263f9_37 ↔ matched check_30a0141263f9_37 e :=
  branch_iff check_30a0141263f9_37 e
example : tests check_30a0141263f9_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第十二条（节选）　地名的冠名权不得实行有偿使用，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_de589094c9ee_12 : Rule :=
  ⟨"地名的冠名权不得实行有偿使用，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_de589094c9ee_12 (e : Evidence) :
    review check_de589094c9ee_12 e = branch check_de589094c9ee_12 ↔ matched check_de589094c9ee_12 e :=
  branch_iff check_de589094c9ee_12 e
example : tests check_de589094c9ee_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十八条（节选）　但当事人另有约定的除外。
另有约定例外核对
-/
def check_82befb60cb79_28 : Rule :=
  ⟨"但", "当事人另有约定", "的除外", .agreement, [], false⟩
theorem rule_82befb60cb79_28 (e : Evidence) :
    review check_82befb60cb79_28 e = branch check_82befb60cb79_28 ↔ matched check_82befb60cb79_28 e :=
  branch_iff check_82befb60cb79_28 e
example : tests check_82befb60cb79_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第二十四条（节选）　法律对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_232e4e643036_24 : Rule :=
  ⟨"", "法律对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_232e4e643036_24 (e : Evidence) :
    review check_232e4e643036_24 e = branch check_232e4e643036_24 ↔ matched check_232e4e643036_24 e :=
  branch_iff check_232e4e643036_24 e
example : tests check_232e4e643036_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第十六条（节选）　除法律另有规定外，不得阻碍另一方实施家庭教育。
另有规定例外核对
-/
def check_b7f049e921a7_16 : Rule :=
  ⟨"除", "法律另有规定", "外，不得阻碍另一方实施家庭教育", .law, [], false⟩
theorem rule_b7f049e921a7_16 (e : Evidence) :
    review check_b7f049e921a7_16 e = branch check_b7f049e921a7_16 ↔ matched check_b7f049e921a7_16 e :=
  branch_iff check_b7f049e921a7_16 e
example : tests check_b7f049e921a7_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843773f02f4
原文节选
第三十三条（节选）　任何单位或者个人不得以任何形式披露未成年人的隐私以及其他不能公开的个人资料，法律法规另有规定的除外。
另有规定例外核对
-/
def check_a2efe1393b67_33 : Rule :=
  ⟨"任何单位或者个人不得以任何形式披露未成年人的隐私以及其他不能公开的个人资料，", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_a2efe1393b67_33 (e : Evidence) :
    review check_a2efe1393b67_33 e = branch check_a2efe1393b67_33 ↔ matched check_a2efe1393b67_33 e :=
  branch_iff check_a2efe1393b67_33 e
example : tests check_a2efe1393b67_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十一条（节选）　综合档案馆和专门档案馆保管的经济、科学、技术、文化等类型档案，进馆后及时向社会开放，国家另有规定的除外。
另有规定例外核对
-/
def check_a0809deadbb0_31 : Rule :=
  ⟨"综合档案馆和专门档案馆保管的经济、科学、技术、文化等类型档案，进馆后及时向社会开放，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_a0809deadbb0_31 (e : Evidence) :
    review check_a0809deadbb0_31 e = branch check_a0809deadbb0_31 ↔ matched check_a0809deadbb0_31 e :=
  branch_iff check_a0809deadbb0_31 e
example : tests check_a0809deadbb0_31 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《广东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a417571de2
原文节选
第十五条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_73217265eb57_15 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_73217265eb57_15 (e : Evidence) :
    review check_73217265eb57_15 e = branch check_73217265eb57_15 ↔ matched check_73217265eb57_15 e :=
  branch_iff check_73217265eb57_15 e
example : tests check_73217265eb57_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第七十条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_ed8512bba398_70 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_ed8512bba398_70 (e : Evidence) :
    review check_ed8512bba398_70 e = branch check_ed8512bba398_70 ↔ matched check_ed8512bba398_70 e :=
  branch_iff check_ed8512bba398_70 e
example : tests check_ed8512bba398_70 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十五条（节选）　涉及未成年人个人社会信用信息的，应当征得未成年人的父母或者其他监护人同意，但是法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_f33edbcd2fa9_25 : Rule :=
  ⟨"涉及未成年人个人社会信用信息的，应当征得未成年人的父母或者其他监护人同意，但是", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_f33edbcd2fa9_25 (e : Evidence) :
    review check_f33edbcd2fa9_25 e = branch check_f33edbcd2fa9_25 ↔ matched check_f33edbcd2fa9_25 e :=
  branch_iff check_f33edbcd2fa9_25 e
example : tests check_f33edbcd2fa9_25 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十条（节选）　法律、行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_f33edbcd2fa9_40 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_f33edbcd2fa9_40 (e : Evidence) :
    review check_f33edbcd2fa9_40 e = branch check_f33edbcd2fa9_40 ↔ matched check_f33edbcd2fa9_40 e :=
  branch_iff check_f33edbcd2fa9_40 e
example : tests check_f33edbcd2fa9_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第九条（节选）　专用标识的使用范围和管理办法由省野生动物保护主管部门制定，国家另有规定的从其规定。
另有规定援引核对
-/
def check_325032f06bc0_9 : Rule :=
  ⟨"专用标识的使用范围和管理办法由省野生动物保护主管部门制定，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_325032f06bc0_9 (e : Evidence) :
    review check_325032f06bc0_9 e = branch check_325032f06bc0_9 ↔ matched check_325032f06bc0_9 e :=
  branch_iff check_325032f06bc0_9 e
example : tests check_325032f06bc0_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第三十九条（节选）　野生动物及其制品种类、名称鉴定由执法部门委托专业技术人员、第三方专业机构或者具有相应司法鉴定资质的鉴定机构承担，国家另有规定的从其规定。
另有规定援引核对
-/
def check_325032f06bc0_39 : Rule :=
  ⟨"野生动物及其制品种类、名称鉴定由执法部门委托专业技术人员、第三方专业机构或者具有相应司法鉴定资质的鉴定机构承担，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_325032f06bc0_39 (e : Evidence) :
    review check_325032f06bc0_39 e = branch check_325032f06bc0_39 ↔ matched check_325032f06bc0_39 e :=
  branch_iff check_325032f06bc0_39 e
example : tests check_325032f06bc0_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

end LocalLaw.Supplement
