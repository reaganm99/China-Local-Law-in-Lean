import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十七条（节选）　违反本条例，法律、法规另有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_3bb4f3e4859a_47 : Rule :=
  ⟨"违反本条例，", "法律、法规另有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_3bb4f3e4859a_47 (e : Evidence) :
    review check_3bb4f3e4859a_47 e = branch check_3bb4f3e4859a_47 ↔ matched check_3bb4f3e4859a_47 e :=
  branch_iff check_3bb4f3e4859a_47 e
example : tests check_3bb4f3e4859a_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927102490f
原文节选
第三条（节选）　国家和省另有规定的从其规定。
另有规定援引核对
-/
def check_62b28c224f87_3 : Rule :=
  ⟨"", "国家和省另有规定", "的从其规定", .stateProvince, [], true⟩
theorem rule_62b28c224f87_3 (e : Evidence) :
    review check_62b28c224f87_3 e = branch check_62b28c224f87_3 ↔ matched check_62b28c224f87_3 e :=
  branch_iff check_62b28c224f87_3 e
example : tests check_62b28c224f87_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二条（节选）　军用、警用犬等特种犬以及动物园、科研用犬的管理，国家有规定的从其规定。
另有规定援引核对
-/
def check_7856588b0f28_2 : Rule :=
  ⟨"军用、警用犬等特种犬以及动物园、科研用犬的管理，", "国家有规定", "的从其规定", .state, [], true⟩
theorem rule_7856588b0f28_2 (e : Evidence) :
    review check_7856588b0f28_2 e = branch check_7856588b0f28_2 ↔ matched check_7856588b0f28_2 e :=
  branch_iff check_7856588b0f28_2 e
example : tests check_7856588b0f28_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《南京市城市数字治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019540ec4ffc0475
原文节选
第二十一条（节选）　除法律、法规另有规定外，政务服务事项应当纳入市一体化政务服务平台办理，实现一次认证、全网通办。
另有规定例外核对
-/
def check_b209d5eb9e30_21 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，政务服务事项应当纳入市一体化政务服务平台办理，实现一次认证、全网通办", .law, [.regulation], false⟩
theorem rule_b209d5eb9e30_21 (e : Evidence) :
    review check_b209d5eb9e30_21 e = branch check_b209d5eb9e30_21 ↔ matched check_b209d5eb9e30_21 e :=
  branch_iff check_b209d5eb9e30_21 e
example : tests check_b209d5eb9e30_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第二条（节选）　法律、法规对宗教活动场所、文物保护单位、历史街区、传统风貌区以及风景名胜区范围内的房屋使用安全管理另有规定的，从其规定。
另有规定援引核对
-/
def check_6d2f56e34b06_2 : Rule :=
  ⟨"", "法律、法规对宗教活动场所、文物保护单位、历史街区、传统风貌区以及风景名胜区范围内的房屋使用安全管理另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_6d2f56e34b06_2 (e : Evidence) :
    review check_6d2f56e34b06_2 e = branch check_6d2f56e34b06_2 ↔ matched check_6d2f56e34b06_2 e :=
  branch_iff check_6d2f56e34b06_2 e
example : tests check_6d2f56e34b06_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e6e6698c
原文节选
第三条（节选）　凡有利于经济建设、社会发展和科技进步的技术成果、技术信息，均可以进行交易，但国家另有规定的除外。
另有规定例外核对
-/
def check_6746d94ace10_3 : Rule :=
  ⟨"凡有利于经济建设、社会发展和科技进步的技术成果、技术信息，均可以进行交易，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_6746d94ace10_3 (e : Evidence) :
    review check_6746d94ace10_3 e = branch check_6746d94ace10_3 ↔ matched check_6746d94ace10_3 e :=
  branch_iff check_6746d94ace10_3 e
example : tests check_6746d94ace10_3 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第五十七条（节选）　公共信用信息提供单位向市公共信用信息管理机构报送社会信用主体失信信息时应当告知、提醒社会信用主体，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_515e0fb155dc_57 : Rule :=
  ⟨"公共信用信息提供单位向市公共信用信息管理机构报送社会信用主体失信信息时应当告知、提醒社会信用主体，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_515e0fb155dc_57 (e : Evidence) :
    review check_515e0fb155dc_57 e = branch check_515e0fb155dc_57 ↔ matched check_515e0fb155dc_57 e :=
  branch_iff check_515e0fb155dc_57 e
example : tests check_515e0fb155dc_57 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第七十条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_3287e27298cb_70 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_3287e27298cb_70 (e : Evidence) :
    review check_3287e27298cb_70 e = branch check_3287e27298cb_70 ↔ matched check_3287e27298cb_70 e :=
  branch_iff check_3287e27298cb_70 e
example : tests check_3287e27298cb_70 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b5f57c0590
原文节选
第四十五条（节选）　法律、法规对红色文化资源中涉及的文物、历史建筑和英雄烈士纪念设施等已有规定的，从其规定。
另有规定援引核对
-/
def check_95c5d8b0a110_45 : Rule :=
  ⟨"", "法律、法规对红色文化资源中涉及的文物、历史建筑和英雄烈士纪念设施等已有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_95c5d8b0a110_45 (e : Evidence) :
    review check_95c5d8b0a110_45 e = branch check_95c5d8b0a110_45 ↔ matched check_95c5d8b0a110_45 e :=
  branch_iff check_95c5d8b0a110_45 e
example : tests check_95c5d8b0a110_45 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第二条（节选）　法律、法规对雨花台烈士陵园涉及的文物、历史建筑和风景名胜区管理已有规定的，从其规定。
另有规定援引核对
-/
def check_3cadbf8f573a_2 : Rule :=
  ⟨"", "法律、法规对雨花台烈士陵园涉及的文物、历史建筑和风景名胜区管理已有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_3cadbf8f573a_2 (e : Evidence) :
    review check_3cadbf8f573a_2 e = branch check_3cadbf8f573a_2 ↔ matched check_3cadbf8f573a_2 e :=
  branch_iff check_3cadbf8f573a_2 e
example : tests check_3cadbf8f573a_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第二十一条（节选）　台湾同胞投资企业为履行产品出口合同所需进口的原材料、燃料、散件、零部件、元器件、配套件、辅料和包装物料，由海关按保税货物进行监管，进口时，免领进口许可证，国家另有规定的除外；
另有规定例外核对
-/
def check_d2c817345546_21 : Rule :=
  ⟨"台湾同胞投资企业为履行产品出口合同所需进口的原材料、燃料、散件、零部件、元器件、配套件、辅料和包装物料，由海关按保税货物进行监管，进口时，免领进口许可证，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_d2c817345546_21 (e : Evidence) :
    review check_d2c817345546_21 e = branch check_d2c817345546_21 ↔ matched check_d2c817345546_21 e :=
  branch_iff check_d2c817345546_21 e
example : tests check_d2c817345546_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
