import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《中国（重庆）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd257baec4887
原文节选
第十三条（节选）　国家对外商投资项目和外商投资企业管理另有规定的，从其规定。
另有规定援引核对
-/
def check_13bb0ee18277_13 : Rule :=
  ⟨"", "国家对外商投资项目和外商投资企业管理另有规定", "的，从其规定", .state, [], true⟩
theorem rule_13bb0ee18277_13 (e : Evidence) :
    review check_13bb0ee18277_13 e = branch check_13bb0ee18277_13 ↔ matched check_13bb0ee18277_13 e :=
  branch_iff check_13bb0ee18277_13 e
example : tests check_13bb0ee18277_13 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《重庆市中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee4cc9e822fb3
原文节选
第五十二条（节选）　除法律、行政法规另有规定外，行业协会、商会应当坚持入会自愿、退会自由的原则，不得强制或者变相强制中小企业入会、阻碍退会；
另有规定例外核对
-/
def check_01a011b1d5d0_52 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，行业协会、商会应当坚持入会自愿、退会自由的原则，不得强制或者变相强制中小企业入会、阻碍退会", .law, [.administrative], false⟩
theorem rule_01a011b1d5d0_52 (e : Evidence) :
    review check_01a011b1d5d0_52 e = branch check_01a011b1d5d0_52 ↔ matched check_01a011b1d5d0_52 e :=
  branch_iff check_01a011b1d5d0_52 e
example : tests check_01a011b1d5d0_52 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c235399073b
原文节选
第六十八条（节选）　法律、行政法规对乡村振兴促进工作有规定的，适用其规定。
另有规定援引核对
-/
def check_50f12768379e_68 : Rule :=
  ⟨"", "法律、行政法规对乡村振兴促进工作有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_50f12768379e_68 (e : Evidence) :
    review check_50f12768379e_68 e = branch check_50f12768379e_68 ↔ matched check_50f12768379e_68 e :=
  branch_iff check_50f12768379e_68 e
example : tests check_50f12768379e_68 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcdd813dd8
原文节选
第四十一条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_0dd2d8b7571c_41 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_0dd2d8b7571c_41 (e : Evidence) :
    review check_0dd2d8b7571c_41 e = branch check_0dd2d8b7571c_41 ↔ matched check_0dd2d8b7571c_41 e :=
  branch_iff check_0dd2d8b7571c_41 e
example : tests check_0dd2d8b7571c_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第二十条（节选）　除法律、法规、规章另有规定外，市场主体迁移后其持有的有效许可证件不再重复办理。
另有规定例外核对
-/
def check_f5a18c8da102_20 : Rule :=
  ⟨"除", "法律、法规、规章另有规定", "外，市场主体迁移后其持有的有效许可证件不再重复办理", .law, [.regulation, .rules], false⟩
theorem rule_f5a18c8da102_20 (e : Evidence) :
    review check_f5a18c8da102_20 e = branch check_f5a18c8da102_20 ↔ matched check_f5a18c8da102_20 e :=
  branch_iff check_f5a18c8da102_20 e
example : tests check_f5a18c8da102_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第三十三条（节选）　除法律、法规另有规定外，任何组织和个人不得干预市场主体加入或者退出行业协会商会。
另有规定例外核对
-/
def check_f5a18c8da102_33 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，任何组织和个人不得干预市场主体加入或者退出行业协会商会", .law, [.regulation], false⟩
theorem rule_f5a18c8da102_33 (e : Evidence) :
    review check_f5a18c8da102_33 e = branch check_f5a18c8da102_33 ↔ matched check_f5a18c8da102_33 e :=
  branch_iff check_f5a18c8da102_33 e
example : tests check_f5a18c8da102_33 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第四十九条（节选）　除法律、法规另有规定外，市场主体有权自主选择中介服务机构，行政机关不得为其指定或者变相指定中介服务机构，不得强制或者变相强制市场主体接受中介服务。
另有规定例外核对
-/
def check_f5a18c8da102_49 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市场主体有权自主选择中介服务机构，行政机关不得为其指定或者变相指定中介服务机构，不得强制或者变相强制市场主体接受中介服务", .law, [.regulation], false⟩
theorem rule_f5a18c8da102_49 (e : Evidence) :
    review check_f5a18c8da102_49 e = branch check_f5a18c8da102_49 ↔ matched check_f5a18c8da102_49 e :=
  branch_iff check_f5a18c8da102_49 e
example : tests check_f5a18c8da102_49 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
原文节选
第六十三条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_f5a18c8da102_63 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_f5a18c8da102_63 (e : Evidence) :
    review check_f5a18c8da102_63 e = branch check_f5a18c8da102_63 ↔ matched check_f5a18c8da102_63 e :=
  branch_iff check_f5a18c8da102_63 e
example : tests check_f5a18c8da102_63 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280858f74a4d
原文节选
第二十四条（节选）　法律、法规对科技成果转化活动以及有关优惠和奖励等另有规定的，从其规定。
另有规定援引核对
-/
def check_a891e7501187_24 : Rule :=
  ⟨"", "法律、法规对科技成果转化活动以及有关优惠和奖励等另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_a891e7501187_24 (e : Evidence) :
    review check_a891e7501187_24 e = branch check_a891e7501187_24 ↔ matched check_a891e7501187_24 e :=
  branch_iff check_a891e7501187_24 e
example : tests check_a891e7501187_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市军事设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef1e8ef850f43
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_4f5cb70ea65d_27 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_4f5cb70ea65d_27 (e : Evidence) :
    review check_4f5cb70ea65d_27 e = branch check_4f5cb70ea65d_27 ↔ matched check_4f5cb70ea65d_27 e :=
  branch_iff check_4f5cb70ea65d_27 e
example : tests check_4f5cb70ea65d_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d5add4f064d
原文节选
第十五条（节选）　本条例另有规定的除外。
另有规定例外核对
-/
def check_4a656ddb1a62_15 : Rule :=
  ⟨"", "本条例另有规定", "的除外", .current, [], false⟩
theorem rule_4a656ddb1a62_15 (e : Evidence) :
    review check_4a656ddb1a62_15 e = branch check_4a656ddb1a62_15 ↔ matched check_4a656ddb1a62_15 e :=
  branch_iff check_4a656ddb1a62_15 e
example : tests check_4a656ddb1a62_15 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四条（节选）　未经登记，不发生效力，但法律另有规定的除外。
另有规定例外核对
-/
def check_093e81c0475a_4 : Rule :=
  ⟨"未经登记，不发生效力，但", "法律另有规定", "的除外", .law, [], false⟩
theorem rule_093e81c0475a_4 (e : Evidence) :
    review check_093e81c0475a_4 e = branch check_093e81c0475a_4 ↔ matched check_093e81c0475a_4 e :=
  branch_iff check_093e81c0475a_4 e
example : tests check_093e81c0475a_4 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018281be31cd2b57
原文节选
第九条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_57ba35863e8a_9 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_57ba35863e8a_9 (e : Evidence) :
    review check_57ba35863e8a_9 e = branch check_57ba35863e8a_9 ↔ matched check_57ba35863e8a_9 e :=
  branch_iff check_57ba35863e8a_9 e
example : tests check_57ba35863e8a_9 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172ca743fe309ee
原文节选
第二条（节选）　地震灾害的防御和减轻，洪水引发的崩塌、滑坡、泥石流的防治，法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_f7dc296989df_2 : Rule :=
  ⟨"地震灾害的防御和减轻，洪水引发的崩塌、滑坡、泥石流的防治，", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_f7dc296989df_2 (e : Evidence) :
    review check_f7dc296989df_2 e = branch check_f7dc296989df_2 ↔ matched check_f7dc296989df_2 e :=
  branch_iff check_f7dc296989df_2 e
example : tests check_f7dc296989df_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第十一条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_7b5d1b11c9b6_11 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7b5d1b11c9b6_11 (e : Evidence) :
    review check_7b5d1b11c9b6_11 e = branch check_7b5d1b11c9b6_11 ↔ matched check_7b5d1b11c9b6_11 e :=
  branch_iff check_7b5d1b11c9b6_11 e
example : tests check_7b5d1b11c9b6_11 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市城市管线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b05fb1e222254
原文节选
第四十五条（节选）　违反本条例规定，法律、法规对法律责任另有规定的，适用其规定。
另有规定援引核对
-/
def check_7b5d1b11c9b6_45 : Rule :=
  ⟨"违反本条例规定，", "法律、法规对法律责任另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7b5d1b11c9b6_45 (e : Evidence) :
    review check_7b5d1b11c9b6_45 e = branch check_7b5d1b11c9b6_45 ↔ matched check_7b5d1b11c9b6_45 e :=
  branch_iff check_7b5d1b11c9b6_45 e
example : tests check_7b5d1b11c9b6_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市大足石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff80818185c0c24e0185c3a374ae132a
原文节选
第二十八条（节选）　违反本条例规定应当予以处罚的行为，法律、行政法规已有规定的，从其规定。
另有规定援引核对
-/
def check_b84bd87824c1_28 : Rule :=
  ⟨"违反本条例规定应当予以处罚的行为，", "法律、行政法规已有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_b84bd87824c1_28 (e : Evidence) :
    review check_b84bd87824c1_28 e = branch check_b84bd87824c1_28 ↔ matched check_b84bd87824c1_28 e :=
  branch_iff check_b84bd87824c1_28 e
example : tests check_b84bd87824c1_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市失业保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bb1392a26
原文节选
第四十三条（节选）　法律、行政法规对违反本条例的行为另有规定的，从其规定。
另有规定援引核对
-/
def check_e06597f54209_43 : Rule :=
  ⟨"", "法律、行政法规对违反本条例的行为另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_e06597f54209_43 (e : Evidence) :
    review check_e06597f54209_43 e = branch check_e06597f54209_43 ↔ matched check_e06597f54209_43 e :=
  branch_iff check_e06597f54209_43 e
example : tests check_e06597f54209_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
原文节选
第四十七条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_a76a38920ba6_47 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_a76a38920ba6_47 (e : Evidence) :
    review check_a76a38920ba6_47 e = branch check_a76a38920ba6_47 ↔ matched check_a76a38920ba6_47 e :=
  branch_iff check_a76a38920ba6_47 e
example : tests check_a76a38920ba6_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第五十二条（节选）　违反本办法规定的行为，法律、行政法规已有规定的，适用其规定。
另有规定援引核对
-/
def check_e5e70d0fa486_52 : Rule :=
  ⟨"违反本办法规定的行为，", "法律、行政法规已有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_e5e70d0fa486_52 (e : Evidence) :
    review check_e5e70d0fa486_52 e = branch check_e5e70d0fa486_52 ↔ matched check_e5e70d0fa486_52 e :=
  branch_iff check_e5e70d0fa486_52 e
example : tests check_e5e70d0fa486_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f23f71e57
原文节选
第八条（节选）　法律对村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_ec5f7c1f0bbc_8 : Rule :=
  ⟨"", "法律对村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [], true⟩
theorem rule_ec5f7c1f0bbc_8 (e : Evidence) :
    review check_ec5f7c1f0bbc_8 e = branch check_ec5f7c1f0bbc_8 ↔ matched check_ec5f7c1f0bbc_8 e :=
  branch_iff check_ec5f7c1f0bbc_8 e
example : tests check_ec5f7c1f0bbc_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019172dc98ce541b
原文节选
第四条（节选）　法律、法规对川剧保护传承对象中属于文物、档案、历史建筑、知识产权、数据等另有规定的，适用其规定。
另有规定援引核对
-/
def check_4efb20da22f9_4 : Rule :=
  ⟨"", "法律、法规对川剧保护传承对象中属于文物、档案、历史建筑、知识产权、数据等另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_4efb20da22f9_4 (e : Evidence) :
    review check_4efb20da22f9_4 e = branch check_4efb20da22f9_4 ↔ matched check_4efb20da22f9_4 e :=
  branch_iff check_4efb20da22f9_4 e
example : tests check_4efb20da22f9_4 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b210c186f5f69
原文节选
第五十条（节选）　违反本条例的行为，法律、法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_0efdf1de99bd_50 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规已有法律责任规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_0efdf1de99bd_50 (e : Evidence) :
    review check_0efdf1de99bd_50 e = branch check_0efdf1de99bd_50 ↔ matched check_0efdf1de99bd_50 e :=
  branch_iff check_0efdf1de99bd_50 e
example : tests check_0efdf1de99bd_50 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194d9422f593fcb
原文节选
第二条（节选）　法律、法规对开发区建设发展另有规定的，适用其规定。
另有规定援引核对
-/
def check_319d75fe0530_2 : Rule :=
  ⟨"", "法律、法规对开发区建设发展另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_319d75fe0530_2 (e : Evidence) :
    review check_319d75fe0530_2 e = branch check_319d75fe0530_2 ↔ matched check_319d75fe0530_2 e :=
  branch_iff check_319d75fe0530_2 e
example : tests check_319d75fe0530_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第十九条（节选）　国家另有规定的，适用其规定。
另有规定援引核对
-/
def check_52e643524797_19 : Rule :=
  ⟨"", "国家另有规定", "的，适用其规定", .state, [], true⟩
theorem rule_52e643524797_19 (e : Evidence) :
    review check_52e643524797_19 e = branch check_52e643524797_19 ↔ matched check_52e643524797_19 e :=
  branch_iff check_52e643524797_19 e
example : tests check_52e643524797_19 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第七十二条（节选）　法律、行政法规对招标人、招标代理机构、投标人、评标委员会成员、中标人等已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_52e643524797_72 : Rule :=
  ⟨"", "法律、行政法规对招标人、招标代理机构、投标人、评标委员会成员、中标人等已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_52e643524797_72 (e : Evidence) :
    review check_52e643524797_72 e = branch check_52e643524797_72 ↔ matched check_52e643524797_72 e :=
  branch_iff check_52e643524797_72 e
example : tests check_52e643524797_72 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01974365460f1f43
原文节选
第八十条（节选）　法律、法规对政府采购工程、货物、服务另有规定的，适用其规定。
另有规定援引核对
-/
def check_52e643524797_80 : Rule :=
  ⟨"", "法律、法规对政府采购工程、货物、服务另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_52e643524797_80 (e : Evidence) :
    review check_52e643524797_80 e = branch check_52e643524797_80 ↔ matched check_52e643524797_80 e :=
  branch_iff check_52e643524797_80 e
example : tests check_52e643524797_80 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d901dc3a84734
原文节选
第九条（节选）　除法律、行政法规另有规定外，数字基础设施建设可以采取政府投资、企业投资、政企合作等多种方式。
另有规定例外核对
-/
def check_99ba332f51f2_9 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，数字基础设施建设可以采取政府投资、企业投资、政企合作等多种方式", .law, [.administrative], false⟩
theorem rule_99ba332f51f2_9 (e : Evidence) :
    review check_99ba332f51f2_9 e = branch check_99ba332f51f2_9 ↔ matched check_99ba332f51f2_9 e :=
  branch_iff check_99ba332f51f2_9 e
example : tests check_99ba332f51f2_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第四十条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_6bd4072b5580_40 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_6bd4072b5580_40 (e : Evidence) :
    review check_6bd4072b5580_40 e = branch check_6bd4072b5580_40 ↔ matched check_6bd4072b5580_40 e :=
  branch_iff check_6bd4072b5580_40 e
example : tests check_6bd4072b5580_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市村镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ab9cee55b4e
原文节选
第五十六条（节选）　国家对村镇小型集中供水另有规定的，适用其规定。
另有规定援引核对
-/
def check_c4c5ea623b58_56 : Rule :=
  ⟨"", "国家对村镇小型集中供水另有规定", "的，适用其规定", .state, [], true⟩
theorem rule_c4c5ea623b58_56 (e : Evidence) :
    review check_c4c5ea623b58_56 e = branch check_c4c5ea623b58_56 ↔ matched check_c4c5ea623b58_56 e :=
  branch_iff check_c4c5ea623b58_56 e
example : tests check_c4c5ea623b58_56 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第十四条（节选）　除法律另有规定外，不得有限制或者排斥民营经济组织的行为。
另有规定例外核对
-/
def check_b9136bcbbbc2_14 : Rule :=
  ⟨"除", "法律另有规定", "外，不得有限制或者排斥民营经济组织的行为", .law, [], false⟩
theorem rule_b9136bcbbbc2_14 (e : Evidence) :
    review check_b9136bcbbbc2_14 e = branch check_b9136bcbbbc2_14 ↔ matched check_b9136bcbbbc2_14 e :=
  branch_iff check_b9136bcbbbc2_14 e
example : tests check_b9136bcbbbc2_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d902d8d0b4857
原文节选
第五十七条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_b9136bcbbbc2_57 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_b9136bcbbbc2_57 (e : Evidence) :
    review check_b9136bcbbbc2_57 e = branch check_b9136bcbbbc2_57 ↔ matched check_b9136bcbbbc2_57 e :=
  branch_iff check_b9136bcbbbc2_57 e
example : tests check_b9136bcbbbc2_57 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199e0c3a7e40e77
原文节选
第三十九条（节选）　违反本条例规定，法律法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_fe14586dbbc0_39 : Rule :=
  ⟨"违反本条例规定，", "法律法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_fe14586dbbc0_39 (e : Evidence) :
    review check_fe14586dbbc0_39 e = branch check_fe14586dbbc0_39 ↔ matched check_fe14586dbbc0_39 e :=
  branch_iff check_fe14586dbbc0_39 e
example : tests check_fe14586dbbc0_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128174be657e0
原文节选
第二十一条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_04601ef9c3f2_21 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_04601ef9c3f2_21 (e : Evidence) :
    review check_04601ef9c3f2_21 e = branch check_04601ef9c3f2_21 ↔ matched check_04601ef9c3f2_21 e :=
  branch_iff check_04601ef9c3f2_21 e
example : tests check_04601ef9c3f2_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五十三条（节选）　法律、法规对物业服务人员从业资格有规定的，适用其规定。
另有规定援引核对
-/
def check_53b44a05d5c7_53 : Rule :=
  ⟨"", "法律、法规对物业服务人员从业资格有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_53b44a05d5c7_53 (e : Evidence) :
    review check_53b44a05d5c7_53 e = branch check_53b44a05d5c7_53 ↔ matched check_53b44a05d5c7_53 e :=
  branch_iff check_53b44a05d5c7_53 e
example : tests check_53b44a05d5c7_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a445871312
原文节选
第五十八条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_53b44a05d5c7_58 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_53b44a05d5c7_58 (e : Evidence) :
    review check_53b44a05d5c7_58 e = branch check_53b44a05d5c7_58 ↔ matched check_53b44a05d5c7_58 e :=
  branch_iff check_53b44a05d5c7_58 e
example : tests check_53b44a05d5c7_58 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市矛盾纠纷多元化解促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5c812d3652a
原文节选
第三十五条（节选）　行政机关、人民团体、人民调解委员会、劳动人事争议仲裁机构、农村土地承包仲裁机构化解矛盾纠纷，以及人民法院办理人民调解协议司法确认案件，不得向当事人收取费用，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_1200e13e8daf_35 : Rule :=
  ⟨"行政机关、人民团体、人民调解委员会、劳动人事争议仲裁机构、农村土地承包仲裁机构化解矛盾纠纷，以及人民法院办理人民调解协议司法确认案件，不得向当事人收取费用，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_1200e13e8daf_35 (e : Evidence) :
    review check_1200e13e8daf_35 e = branch check_1200e13e8daf_35 ↔ matched check_1200e13e8daf_35 e :=
  branch_iff check_1200e13e8daf_35 e
example : tests check_1200e13e8daf_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第二条（节选）　法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_423c1931157d_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_423c1931157d_2 (e : Evidence) :
    review check_423c1931157d_2 e = branch check_423c1931157d_2 ↔ matched check_423c1931157d_2 e :=
  branch_iff check_423c1931157d_2 e
example : tests check_423c1931157d_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14364fa7e6627
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_423c1931157d_65 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_423c1931157d_65 (e : Evidence) :
    review check_423c1931157d_65 e = branch check_423c1931157d_65 ↔ matched check_423c1931157d_65 e :=
  branch_iff check_423c1931157d_65 e
example : tests check_423c1931157d_65 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018281b75148538e
原文节选
第二十五条（节选）　法律、法规对红色资源中涉及的文物、革命烈士纪念设施、历史建筑及非物质文化遗产等已有规定的，适用其规定。
另有规定援引核对
-/
def check_460a103c8bc2_25 : Rule :=
  ⟨"", "法律、法规对红色资源中涉及的文物、革命烈士纪念设施、历史建筑及非物质文化遗产等已有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_460a103c8bc2_25 (e : Evidence) :
    review check_460a103c8bc2_25 e = branch check_460a103c8bc2_25 ↔ matched check_460a103c8bc2_25 e :=
  branch_iff check_460a103c8bc2_25 e
example : tests check_460a103c8bc2_25 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第二十七条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_7204e72cd1df_27 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_7204e72cd1df_27 (e : Evidence) :
    review check_7204e72cd1df_27 e = branch check_7204e72cd1df_27 ↔ matched check_7204e72cd1df_27 e :=
  branch_iff check_7204e72cd1df_27 e
example : tests check_7204e72cd1df_27 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d419af64f8d
原文节选
第十四条（节选）　具备岸电供应条件的港口、码头、装卸站、水上服务区应当向具备岸电使用条件的船舶提供岸电，具备岸电使用条件的船舶靠泊应当按照国家有关规定使用岸电，国家另有规定的除外。
另有规定例外核对
-/
def check_f2ca92bce3e8_14 : Rule :=
  ⟨"具备岸电供应条件的港口、码头、装卸站、水上服务区应当向具备岸电使用条件的船舶提供岸电，具备岸电使用条件的船舶靠泊应当按照国家有关规定使用岸电，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_f2ca92bce3e8_14 (e : Evidence) :
    review check_f2ca92bce3e8_14 e = branch check_f2ca92bce3e8_14 ↔ matched check_f2ca92bce3e8_14 e :=
  branch_iff check_f2ca92bce3e8_14 e
example : tests check_f2ca92bce3e8_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《重庆市艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dada51c0e54
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_bf2be12d91e4_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_bf2be12d91e4_46 (e : Evidence) :
    review check_bf2be12d91e4_46 e = branch check_bf2be12d91e4_46 ↔ matched check_bf2be12d91e4_46 e :=
  branch_iff check_bf2be12d91e4_46 e
example : tests check_bf2be12d91e4_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市野生动物保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019fff2bd2e3309d
原文节选
第二十八条（节选）　违反本规定的行为，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_697194218e5e_28 : Rule :=
  ⟨"违反本规定的行为，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_697194218e5e_28 (e : Evidence) :
    review check_697194218e5e_28 e = branch check_697194218e5e_28 ↔ matched check_697194218e5e_28 e :=
  branch_iff check_697194218e5e_28 e
example : tests check_697194218e5e_28 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017ffddfc0a0325d
原文节选
第五十六条（节选）　法律、行政法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_a86ce9b2de09_56 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_a86ce9b2de09_56 (e : Evidence) :
    review check_a86ce9b2de09_56 e = branch check_a86ce9b2de09_56 ↔ matched check_a86ce9b2de09_56 e :=
  branch_iff check_a86ce9b2de09_56 e
example : tests check_a86ce9b2de09_56 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《重庆市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019ff47326b03423
原文节选
第五十三条（节选）　违反本条例规定，法律、行政法规已有法律责任规定的，适用其规定。
另有规定援引核对
-/
def check_da9d7d22325c_53 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有法律责任规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_da9d7d22325c_53 (e : Evidence) :
    review check_da9d7d22325c_53 e = branch check_da9d7d22325c_53 ↔ matched check_da9d7d22325c_53 e :=
  branch_iff check_da9d7d22325c_53 e
example : tests check_da9d7d22325c_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
