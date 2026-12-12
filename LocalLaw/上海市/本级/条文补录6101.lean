import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第十条（节选）　产品或者其包装上的标识必须真实,并符合下列要求：（一）有产品质量检验合格证明；（二）有中文标明的产品名称、生产厂厂名和厂址；
列举前两项分别核对
-/
def check_2515c7d45b79_10 : Rule :=
  ⟨"产品或者其包装上的标识必须真实,并符合下列要求", .must, "有产品质量检验合格证明", "有中文标明的产品名称、生产厂厂名和厂址"⟩
theorem rule_2515c7d45b79_10 (e : Evidence) (i : Position) :
    review check_2515c7d45b79_10 e i = .fulfilled ↔
    e.applies check_2515c7d45b79_10 i (words check_2515c7d45b79_10 i) = .yes ∧
    e.fact check_2515c7d45b79_10 i (words check_2515c7d45b79_10 i) = .yes :=
  positive_iff check_2515c7d45b79_10 e i
example : tests check_2515c7d45b79_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第二十七条（节选）　检验、判定产品质量的依据包括：（一）国家标准、行业标准、地方标准和企业标准；（二）产品标识、产品包装上明示的内容，或者以产品说明、实物样品等方式表明的质量状况；
列举前两项归类核对
-/
def check_2515c7d45b79_27 : Rule :=
  ⟨"检验、判定产品质量的依据包括", .member, "国家标准、行业标准、地方标准和企业标准", "产品标识、产品包装上明示的内容，或者以产品说明、实物样品等方式表明的质量状况"⟩
theorem rule_2515c7d45b79_27 (e : Evidence) (i : Position) :
    review check_2515c7d45b79_27 e i = .listed ↔
    e.applies check_2515c7d45b79_27 i (words check_2515c7d45b79_27 i) = .yes ∧
    e.fact check_2515c7d45b79_27 i (words check_2515c7d45b79_27 i) = .yes :=
  positive_iff check_2515c7d45b79_27 e i
example : tests check_2515c7d45b79_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2d77a4a4fed
原文节选
第二条（节选）　下列规范性文件，应当报送市人大常委会备案：（一）市人民政府制定的规章；（二）市人民政府制定的决定、命令、规定、办法等规范性文件；
列举前两项分别核对
-/
def check_5b5b877011dc_2 : Rule :=
  ⟨"下列规范性文件，应当报送市人大常委会备案", .must, "市人民政府制定的规章", "市人民政府制定的决定、命令、规定、办法等规范性文件"⟩
theorem rule_5b5b877011dc_2 (e : Evidence) (i : Position) :
    review check_5b5b877011dc_2 e i = .fulfilled ↔
    e.applies check_5b5b877011dc_2 i (words check_5b5b877011dc_2 i) = .yes ∧
    e.fact check_5b5b877011dc_2 i (words check_5b5b877011dc_2 i) = .yes :=
  positive_iff check_5b5b877011dc_2 e i
example : tests check_5b5b877011dc_2 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46d783483
原文节选
第八条（节选）　提请市人大常委会审议的重大事项议案或者报告，应当真实、准确，包括以下主要内容：（一）该重大事项的基本情况和需要解决的问题；（二）与该重大事项有关的法律、法规的规定和政策依据；
列举前两项归类核对
-/
def check_d5224918ca12_8 : Rule :=
  ⟨"提请市人大常委会审议的重大事项议案或者报告，应当真实、准确，包括以下主要内容", .member, "该重大事项的基本情况和需要解决的问题", "与该重大事项有关的法律、法规的规定和政策依据"⟩
theorem rule_d5224918ca12_8 (e : Evidence) (i : Position) :
    review check_d5224918ca12_8 e i = .listed ↔
    e.applies check_d5224918ca12_8 i (words check_d5224918ca12_8 i) = .yes ∧
    e.fact check_d5224918ca12_8 i (words check_d5224918ca12_8 i) = .yes :=
  positive_iff check_d5224918ca12_8 e i
example : tests check_d5224918ca12_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十二条（节选）　代表团团长的主要职责是：（一）召集并主持代表团全体会议；（二）组织本代表团审议会议议案和有关报告；
列举前两项归类核对
-/
def check_7de648ef3620_12 : Rule :=
  ⟨"代表团团长的主要职责是", .member, "召集并主持代表团全体会议", "组织本代表团审议会议议案和有关报告"⟩
theorem rule_7de648ef3620_12 (e : Evidence) (i : Position) :
    review check_7de648ef3620_12 e i = .listed ↔
    e.applies check_7de648ef3620_12 i (words check_7de648ef3620_12 i) = .yes ∧
    e.fact check_7de648ef3620_12 i (words check_7de648ef3620_12 i) = .yes :=
  positive_iff check_7de648ef3620_12 e i
example : tests check_7de648ef3620_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第十七条（节选）　常务主席的职责是：（一）召集并主持主席团会议；（二）对属于主席团职权范围内的事项向主席团提出建议；
列举前两项归类核对
-/
def check_7de648ef3620_17 : Rule :=
  ⟨"常务主席的职责是", .member, "召集并主持主席团会议", "对属于主席团职权范围内的事项向主席团提出建议"⟩
theorem rule_7de648ef3620_17 (e : Evidence) (i : Position) :
    review check_7de648ef3620_17 e i = .listed ↔
    e.applies check_7de648ef3620_17 i (words check_7de648ef3620_17 i) = .yes ∧
    e.fact check_7de648ef3620_17 i (words check_7de648ef3620_17 i) = .yes :=
  positive_iff check_7de648ef3620_17 e i
example : tests check_7de648ef3620_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第五条（节选）　市和区、县价格主管部门在价格管理方面的主要职责是：（一）贯彻执行和监督实施价格法律、法规及上级价格主管部门制定的有关价格的行政措施和调控方案；（二）按照价格管理权限，拟定本级政府定价目录内的价格，制定或者拟定本级政府指导价目录内的定价原则、作价办法、基准价和浮动幅度、最高限价和最低限价；
列举前两项归类核对
-/
def check_af5ba4684db7_5 : Rule :=
  ⟨"市和区、县价格主管部门在价格管理方面的主要职责是", .member, "贯彻执行和监督实施价格法律、法规及上级价格主管部门制定的有关价格的行政措施和调控方案", "按照价格管理权限，拟定本级政府定价目录内的价格，制定或者拟定本级政府指导价目录内的定价原则、作价办法、基准价和浮动幅度、最高限价和最低限价"⟩
theorem rule_af5ba4684db7_5 (e : Evidence) (i : Position) :
    review check_af5ba4684db7_5 e i = .listed ↔
    e.applies check_af5ba4684db7_5 i (words check_af5ba4684db7_5 i) = .yes ∧
    e.fact check_af5ba4684db7_5 i (words check_af5ba4684db7_5 i) = .yes :=
  positive_iff check_af5ba4684db7_5 e i
example : tests check_af5ba4684db7_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第六条（节选）　公园管理机构主要职责：（一）依法实施公园的规划建设，加强财产管理，保证设备设施完好，提高园林艺术水平，创造优美环境；（二）实行优质服务，维护公园秩序，保障游客安全；
列举前两项归类核对
-/
def check_90f9289fdf52_6 : Rule :=
  ⟨"公园管理机构主要职责", .member, "依法实施公园的规划建设，加强财产管理，保证设备设施完好，提高园林艺术水平，创造优美环境", "实行优质服务，维护公园秩序，保障游客安全"⟩
theorem rule_90f9289fdf52_6 (e : Evidence) (i : Position) :
    review check_90f9289fdf52_6 e i = .listed ↔
    e.applies check_90f9289fdf52_6 i (words check_90f9289fdf52_6 i) = .yes ∧
    e.fact check_90f9289fdf52_6 i (words check_90f9289fdf52_6 i) = .yes :=
  positive_iff check_90f9289fdf52_6 e i
example : tests check_90f9289fdf52_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128534c6c12ea
原文节选
第三条（节选）　本条例所称地名包括：（一）区、县、乡、镇、街道、村等名称；（二）山丘、河流、湖泊、岛屿、礁、沙洲、滩涂、水道等名称；
列举前两项归类核对
-/
def check_ca0bdcdcb82c_3 : Rule :=
  ⟨"本条例所称地名包括", .member, "区、县、乡、镇、街道、村等名称", "山丘、河流、湖泊、岛屿、礁、沙洲、滩涂、水道等名称"⟩
theorem rule_ca0bdcdcb82c_3 (e : Evidence) (i : Position) :
    review check_ca0bdcdcb82c_3 e i = .listed ↔
    e.applies check_ca0bdcdcb82c_3 i (words check_ca0bdcdcb82c_3 i) = .yes ∧
    e.fact check_ca0bdcdcb82c_3 i (words check_ca0bdcdcb82c_3 i) = .yes :=
  positive_iff check_ca0bdcdcb82c_3 e i
example : tests check_ca0bdcdcb82c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba34b9056295
原文节选
第五十条（节选）　规划行政管理部门应当对下列情况进行监督检查：（一）未经规划许可的建设用地和建设工程情况；（二）规划许可的执行情况；
列举前两项分别核对
-/
def check_f9563f9fdfd6_50 : Rule :=
  ⟨"规划行政管理部门应当对下列情况进行监督检查", .must, "未经规划许可的建设用地和建设工程情况", "规划许可的执行情况"⟩
theorem rule_f9563f9fdfd6_50 (e : Evidence) (i : Position) :
    review check_f9563f9fdfd6_50 e i = .fulfilled ↔
    e.applies check_f9563f9fdfd6_50 i (words check_f9563f9fdfd6_50 i) = .yes ∧
    e.fact check_f9563f9fdfd6_50 i (words check_f9563f9fdfd6_50 i) = .yes :=
  positive_iff check_f9563f9fdfd6_50 e i
example : tests check_f9563f9fdfd6_50 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十一条（节选）　农业技术推广机构的职责是：（一）参与制定农业技术推广计划并组织实施；（二）组织农业技术的专业培训；
列举前两项归类核对
-/
def check_ddc7d9b8d56c_11 : Rule :=
  ⟨"农业技术推广机构的职责是", .member, "参与制定农业技术推广计划并组织实施", "组织农业技术的专业培训"⟩
theorem rule_ddc7d9b8d56c_11 (e : Evidence) (i : Position) :
    review check_ddc7d9b8d56c_11 e i = .listed ↔
    e.applies check_ddc7d9b8d56c_11 i (words check_ddc7d9b8d56c_11 i) = .yes ∧
    e.fact check_ddc7d9b8d56c_11 i (words check_ddc7d9b8d56c_11 i) = .yes :=
  positive_iff check_ddc7d9b8d56c_11 e i
example : tests check_ddc7d9b8d56c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十二条（节选）　村级农业服务组织和群众性科技组织应当配合农业技术推广机构做好以下各项工作：（一）实施农业技术推广计划；（二）组织应用先进的农业科研成果和成熟适用的农业技术；
列举前两项分别核对
-/
def check_ddc7d9b8d56c_12 : Rule :=
  ⟨"村级农业服务组织和群众性科技组织应当配合农业技术推广机构做好以下各项工作", .must, "实施农业技术推广计划", "组织应用先进的农业科研成果和成熟适用的农业技术"⟩
theorem rule_ddc7d9b8d56c_12 (e : Evidence) (i : Position) :
    review check_ddc7d9b8d56c_12 e i = .fulfilled ↔
    e.applies check_ddc7d9b8d56c_12 i (words check_ddc7d9b8d56c_12 i) = .yes ∧
    e.fact check_ddc7d9b8d56c_12 i (words check_ddc7d9b8d56c_12 i) = .yes :=
  positive_iff check_ddc7d9b8d56c_12 e i
example : tests check_ddc7d9b8d56c_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第十五条（节选）　农业技术推广人员应尽下列义务：（一）宣传贯彻农业的法律、法规、规章制度和方针、政策；（二）承担和完成农业技术推广的计划和项目；
列举前两项归类核对
-/
def check_ddc7d9b8d56c_15 : Rule :=
  ⟨"农业技术推广人员应尽下列义务", .member, "宣传贯彻农业的法律、法规、规章制度和方针、政策", "承担和完成农业技术推广的计划和项目"⟩
theorem rule_ddc7d9b8d56c_15 (e : Evidence) (i : Position) :
    review check_ddc7d9b8d56c_15 e i = .listed ↔
    e.applies check_ddc7d9b8d56c_15 i (words check_ddc7d9b8d56c_15 i) = .yes ∧
    e.fact check_ddc7d9b8d56c_15 i (words check_ddc7d9b8d56c_15 i) = .yes :=
  positive_iff check_ddc7d9b8d56c_15 e i
example : tests check_ddc7d9b8d56c_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第二十三条（节选）　农民专业合作社的下列事项应当向成员公开：（一）农民专业合作社的重大经营决策的执行情况；（二）国家财政直接补助和他人捐赠形成的财产情况；
列举前两项分别核对
-/
def check_e04cbaf9dbe2_23 : Rule :=
  ⟨"农民专业合作社的下列事项应当向成员公开", .must, "农民专业合作社的重大经营决策的执行情况", "国家财政直接补助和他人捐赠形成的财产情况"⟩
theorem rule_e04cbaf9dbe2_23 (e : Evidence) (i : Position) :
    review check_e04cbaf9dbe2_23 e i = .fulfilled ↔
    e.applies check_e04cbaf9dbe2_23 i (words check_e04cbaf9dbe2_23 i) = .yes ∧
    e.fact check_e04cbaf9dbe2_23 i (words check_e04cbaf9dbe2_23 i) = .yes :=
  positive_iff check_e04cbaf9dbe2_23 e i
example : tests check_e04cbaf9dbe2_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市市级预算审查监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4ee163511
原文节选
第六条（节选）　市人大常委会监督预算的执行，主要内容是：（一）贯彻落实市人民代表大会关于预算决议的情况；（二）组织预算收入的情况；
列举前两项归类核对
-/
def check_ac82bcee2ac5_6 : Rule :=
  ⟨"市人大常委会监督预算的执行，主要内容是", .member, "贯彻落实市人民代表大会关于预算决议的情况", "组织预算收入的情况"⟩
theorem rule_ac82bcee2ac5_6 (e : Evidence) (i : Position) :
    review check_ac82bcee2ac5_6 e i = .listed ↔
    e.applies check_ac82bcee2ac5_6 i (words check_ac82bcee2ac5_6 i) = .yes ∧
    e.fact check_ac82bcee2ac5_6 i (words check_ac82bcee2ac5_6 i) = .yes :=
  positive_iff check_ac82bcee2ac5_6 e i
example : tests check_ac82bcee2ac5_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第十八条（节选）　市科学技术行政部门的主要职责是：（一）宣传、执行有关技术市场的法律、法规，检查技术市场遵守有关法律、法规的情况；（二）管理技术市场基金；
列举前两项归类核对
-/
def check_2c0142faf49a_18 : Rule :=
  ⟨"市科学技术行政部门的主要职责是", .member, "宣传、执行有关技术市场的法律、法规，检查技术市场遵守有关法律、法规的情况", "管理技术市场基金"⟩
theorem rule_2c0142faf49a_18 (e : Evidence) (i : Position) :
    review check_2c0142faf49a_18 e i = .listed ↔
    e.applies check_2c0142faf49a_18 i (words check_2c0142faf49a_18 i) = .yes ∧
    e.fact check_2c0142faf49a_18 i (words check_2c0142faf49a_18 i) = .yes :=
  positive_iff check_2c0142faf49a_18 e i
example : tests check_2c0142faf49a_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十一条（节选）　排水与污水处理规划主要包括下列内容：（一）规划范围；（二）规划目标与标准；
列举前两项归类核对
-/
def check_efc9d9465cf8_11 : Rule :=
  ⟨"排水与污水处理规划主要包括下列内容", .member, "规划范围", "规划目标与标准"⟩
theorem rule_efc9d9465cf8_11 (e : Evidence) (i : Position) :
    review check_efc9d9465cf8_11 e i = .listed ↔
    e.applies check_efc9d9465cf8_11 i (words check_efc9d9465cf8_11 i) = .yes ∧
    e.fact check_efc9d9465cf8_11 i (words check_efc9d9465cf8_11 i) = .yes :=
  positive_iff check_efc9d9465cf8_11 e i
example : tests check_efc9d9465cf8_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十一条（节选）　教育督导机构对人民政府相关职能部门和下级人民政府实施的教育督导，包括下列事项：（一）教育相关规划的部署与落实、各级各类教育协调发展情况；（二）教育经费的投入、管理与使用情况；
列举前两项归类核对
-/
def check_e1c0a8b502c2_11 : Rule :=
  ⟨"教育督导机构对人民政府相关职能部门和下级人民政府实施的教育督导，包括下列事项", .member, "教育相关规划的部署与落实、各级各类教育协调发展情况", "教育经费的投入、管理与使用情况"⟩
theorem rule_e1c0a8b502c2_11 (e : Evidence) (i : Position) :
    review check_e1c0a8b502c2_11 e i = .listed ↔
    e.applies check_e1c0a8b502c2_11 i (words check_e1c0a8b502c2_11 i) = .yes ∧
    e.fact check_e1c0a8b502c2_11 i (words check_e1c0a8b502c2_11 i) = .yes :=
  positive_iff check_e1c0a8b502c2_11 e i
example : tests check_e1c0a8b502c2_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十二条（节选）　教育督导机构对学校实施的教育督导，包括下列事项：（一）依法自主办学与民主管理情况；（二）素质教育、课程建设与教育教学日常管理情况；
列举前两项归类核对
-/
def check_e1c0a8b502c2_12 : Rule :=
  ⟨"教育督导机构对学校实施的教育督导，包括下列事项", .member, "依法自主办学与民主管理情况", "素质教育、课程建设与教育教学日常管理情况"⟩
theorem rule_e1c0a8b502c2_12 (e : Evidence) (i : Position) :
    review check_e1c0a8b502c2_12 e i = .listed ↔
    e.applies check_e1c0a8b502c2_12 i (words check_e1c0a8b502c2_12 i) = .yes ∧
    e.fact check_e1c0a8b502c2_12 i (words check_e1c0a8b502c2_12 i) = .yes :=
  positive_iff check_e1c0a8b502c2_12 e i
example : tests check_e1c0a8b502c2_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市行业协会商会条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cb175ab070f34
原文节选
第十九条（节选）　会员（会员代表）大会行使下列职权：（一）制定、修改章程、会费标准，以及会长（理事长）、副会长（副理事长）、理事、监事长、监事选举办法；（二）选举或者罢免理事、监事；
列举前两项归类核对
-/
def check_3795c534d58a_19 : Rule :=
  ⟨"会员（会员代表）大会行使下列职权", .member, "制定、修改章程、会费标准，以及会长（理事长）、副会长（副理事长）、理事、监事长、监事选举办法", "选举或者罢免理事、监事"⟩
theorem rule_3795c534d58a_19 (e : Evidence) (i : Position) :
    review check_3795c534d58a_19 e i = .listed ↔
    e.applies check_3795c534d58a_19 i (words check_3795c534d58a_19 i) = .yes ∧
    e.fact check_3795c534d58a_19 i (words check_3795c534d58a_19 i) = .yes :=
  positive_iff check_3795c534d58a_19 e i
example : tests check_3795c534d58a_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4644457963b5
原文节选
第二十一条（节选）　轨道交通企业应当按照以下要求向乘客提供信息服务：（一）通过广播、电子显示屏等向乘客提供列车到达、间隔以及安全提示等信息；（二）在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示；
列举前两项分别核对
-/
def check_a0188ff8101d_21 : Rule :=
  ⟨"轨道交通企业应当按照以下要求向乘客提供信息服务", .must, "通过广播、电子显示屏等向乘客提供列车到达、间隔以及安全提示等信息", "在车站醒目处公布首末班车行车时刻、列车运行状况提示和换乘指示"⟩
theorem rule_a0188ff8101d_21 (e : Evidence) (i : Position) :
    review check_a0188ff8101d_21 e i = .fulfilled ↔
    e.applies check_a0188ff8101d_21 i (words check_a0188ff8101d_21 i) = .yes ∧
    e.fact check_a0188ff8101d_21 i (words check_a0188ff8101d_21 i) = .yes :=
  positive_iff check_a0188ff8101d_21 e i
example : tests check_a0188ff8101d_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第六条（节选）　市新闻出版主管部门（以下称市出版主管部门）是本市音像制品经营活动的主管部门，其主要职责是：（一）贯彻执行国家和本市的有关法律、法规，负责本条例的实施；（二）负责制定、组织实施本市音像事业的发展规划，并对音像制品经营单位的设立实行总量调控；
列举前两项归类核对
-/
def check_1b77d9107148_6 : Rule :=
  ⟨"市新闻出版主管部门（以下称市出版主管部门）是本市音像制品经营活动的主管部门，其主要职责是", .member, "贯彻执行国家和本市的有关法律、法规，负责本条例的实施", "负责制定、组织实施本市音像事业的发展规划，并对音像制品经营单位的设立实行总量调控"⟩
theorem rule_1b77d9107148_6 (e : Evidence) (i : Position) :
    review check_1b77d9107148_6 e i = .listed ↔
    e.applies check_1b77d9107148_6 i (words check_1b77d9107148_6 i) = .yes ∧
    e.fact check_1b77d9107148_6 i (words check_1b77d9107148_6 i) = .yes :=
  positive_iff check_1b77d9107148_6 e i
example : tests check_1b77d9107148_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市音像制品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fbcf9ff2a14
原文节选
第七条（节选）　区主管音像制品的部门，负责对本辖区内音像制品经营活动的监督和管理，业务上受市出版主管部门的监督和指导，其主要职责是：（一）贯彻执行国家和本市的有关法律、法规；（二）根据本市音像事业的发展规划，制定本辖区内音像事业的发展计划并组织实施；
列举前两项归类核对
-/
def check_1b77d9107148_7 : Rule :=
  ⟨"区主管音像制品的部门，负责对本辖区内音像制品经营活动的监督和管理，业务上受市出版主管部门的监督和指导，其主要职责是", .member, "贯彻执行国家和本市的有关法律、法规", "根据本市音像事业的发展规划，制定本辖区内音像事业的发展计划并组织实施"⟩
theorem rule_1b77d9107148_7 (e : Evidence) (i : Position) :
    review check_1b77d9107148_7 e i = .listed ↔
    e.applies check_1b77d9107148_7 i (words check_1b77d9107148_7 i) = .yes ∧
    e.fact check_1b77d9107148_7 i (words check_1b77d9107148_7 i) = .yes :=
  positive_iff check_1b77d9107148_7 e i
example : tests check_1b77d9107148_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第八条（节选）　审查监督财政政策的重点包括下列内容：（一）财政政策贯彻落实国家及本市方针政策和决策部署的情况；（二）与经济社会发展目标和宏观调控总体要求相衔接的情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_8 : Rule :=
  ⟨"审查监督财政政策的重点包括下列内容", .member, "财政政策贯彻落实国家及本市方针政策和决策部署的情况", "与经济社会发展目标和宏观调控总体要求相衔接的情况"⟩
theorem rule_9b22b1f1488f_8 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_8 e i = .listed ↔
    e.applies check_9b22b1f1488f_8 i (words check_9b22b1f1488f_8 i) = .yes ∧
    e.fact check_9b22b1f1488f_8 i (words check_9b22b1f1488f_8 i) = .yes :=
  positive_iff check_9b22b1f1488f_8 e i
example : tests check_9b22b1f1488f_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第九条（节选）　审查监督支出总量和结构的重点包括下列内容：（一）支出总量和结构贯彻落实国家及本市方针政策和决策部署的情况；（二）支出总量及其增减的情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_9 : Rule :=
  ⟨"审查监督支出总量和结构的重点包括下列内容", .member, "支出总量和结构贯彻落实国家及本市方针政策和决策部署的情况", "支出总量及其增减的情况"⟩
theorem rule_9b22b1f1488f_9 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_9 e i = .listed ↔
    e.applies check_9b22b1f1488f_9 i (words check_9b22b1f1488f_9 i) = .yes ∧
    e.fact check_9b22b1f1488f_9 i (words check_9b22b1f1488f_9 i) = .yes :=
  positive_iff check_9b22b1f1488f_9 e i
example : tests check_9b22b1f1488f_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十条（节选）　审查监督政府性基金预算的重点包括下列内容：（一）基金项目征收、使用和期限符合法律、法规规定的情况；（二）收支政策和预算安排的合理性、可行性、可持续性的情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_10 : Rule :=
  ⟨"审查监督政府性基金预算的重点包括下列内容", .member, "基金项目征收、使用和期限符合法律、法规规定的情况", "收支政策和预算安排的合理性、可行性、可持续性的情况"⟩
theorem rule_9b22b1f1488f_10 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_10 e i = .listed ↔
    e.applies check_9b22b1f1488f_10 i (words check_9b22b1f1488f_10 i) = .yes ∧
    e.fact check_9b22b1f1488f_10 i (words check_9b22b1f1488f_10 i) = .yes :=
  positive_iff check_9b22b1f1488f_10 e i
example : tests check_9b22b1f1488f_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十一条（节选）　审查监督国有资本经营预算的重点包括下列内容：（一）预算范围完整、制度规范的情况；（二）国有资本足额上缴收益和产权转让等收入的情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_11 : Rule :=
  ⟨"审查监督国有资本经营预算的重点包括下列内容", .member, "预算范围完整、制度规范的情况", "国有资本足额上缴收益和产权转让等收入的情况"⟩
theorem rule_9b22b1f1488f_11 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_11 e i = .listed ↔
    e.applies check_9b22b1f1488f_11 i (words check_9b22b1f1488f_11 i) = .yes ∧
    e.fact check_9b22b1f1488f_11 i (words check_9b22b1f1488f_11 i) = .yes :=
  positive_iff check_9b22b1f1488f_11 e i
example : tests check_9b22b1f1488f_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十二条（节选）　审查监督社会保险基金预算的重点包括下列内容：（一）各项基金收支安排、财政补助和预算平衡的情况；（二）预算安排贯彻落实社会保障政策的情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_12 : Rule :=
  ⟨"审查监督社会保险基金预算的重点包括下列内容", .member, "各项基金收支安排、财政补助和预算平衡的情况", "预算安排贯彻落实社会保障政策的情况"⟩
theorem rule_9b22b1f1488f_12 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_12 e i = .listed ↔
    e.applies check_9b22b1f1488f_12 i (words check_9b22b1f1488f_12 i) = .yes ∧
    e.fact check_9b22b1f1488f_12 i (words check_9b22b1f1488f_12 i) = .yes :=
  positive_iff check_9b22b1f1488f_12 e i
example : tests check_9b22b1f1488f_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第十三条（节选）　审查监督地方政府债务的重点包括下列内容：（一）地方政府债务纳入预算管理的情况；（二）地方政府新增一般债务限额和专项债务限额的合理性情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_13 : Rule :=
  ⟨"审查监督地方政府债务的重点包括下列内容", .member, "地方政府债务纳入预算管理的情况", "地方政府新增一般债务限额和专项债务限额的合理性情况"⟩
theorem rule_9b22b1f1488f_13 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_13 e i = .listed ↔
    e.applies check_9b22b1f1488f_13 i (words check_9b22b1f1488f_13 i) = .yes ∧
    e.fact check_9b22b1f1488f_13 i (words check_9b22b1f1488f_13 i) = .yes :=
  positive_iff check_9b22b1f1488f_13 e i
example : tests check_9b22b1f1488f_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《上海市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e29bcda96638b
原文节选
第三十四条（节选）　预算执行情况监督的主要内容：（一）执行本级人民代表大会及其常委会决议、决定的情况；（二）组织预算收入的情况；
列举前两项归类核对
-/
def check_9b22b1f1488f_34 : Rule :=
  ⟨"预算执行情况监督的主要内容", .member, "执行本级人民代表大会及其常委会决议、决定的情况", "组织预算收入的情况"⟩
theorem rule_9b22b1f1488f_34 (e : Evidence) (i : Position) :
    review check_9b22b1f1488f_34 e i = .listed ↔
    e.applies check_9b22b1f1488f_34 i (words check_9b22b1f1488f_34 i) = .yes ∧
    e.fact check_9b22b1f1488f_34 i (words check_9b22b1f1488f_34 i) = .yes :=
  positive_iff check_9b22b1f1488f_34 e i
example : tests check_9b22b1f1488f_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十四条（节选）　自贸试验区按照国家部署，支持金融领域功能性平台建设，主要包括：（一）支持证券交易场所优化科创板相关规则设计，支持新产业新业态新技术领域内突破关键核心技术企业在科创板融资发展；（二）支持保险交易场所建设国际再保险登记交易中心，构建机构集聚中心、业务交易中心、风险管理中心，并建立统一登记服务体系；
列举前两项归类核对
-/
def check_61edc11408c6_24 : Rule :=
  ⟨"自贸试验区按照国家部署，支持金融领域功能性平台建设，主要包括", .member, "支持证券交易场所优化科创板相关规则设计，支持新产业新业态新技术领域内突破关键核心技术企业在科创板融资发展", "支持保险交易场所建设国际再保险登记交易中心，构建机构集聚中心、业务交易中心、风险管理中心，并建立统一登记服务体系"⟩
theorem rule_61edc11408c6_24 (e : Evidence) (i : Position) :
    review check_61edc11408c6_24 e i = .listed ↔
    e.applies check_61edc11408c6_24 i (words check_61edc11408c6_24 i) = .yes ∧
    e.fact check_61edc11408c6_24 i (words check_61edc11408c6_24 i) = .yes :=
  positive_iff check_61edc11408c6_24 e i
example : tests check_61edc11408c6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
