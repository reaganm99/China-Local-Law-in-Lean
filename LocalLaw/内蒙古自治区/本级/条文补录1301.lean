import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《内蒙古自治区中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9df1a4b7ce2
原文节选
第五十二条（节选）　任何部门和个人不得强制或者变相强制中小企业接受指定产品或者服务；
直接禁止行为
-/
def check_f5d37619ae8b_52 : Rule := ⟨.direct, "任何部门和个人", "", "强制或者变相强制中小企业接受指定产品或者服务"⟩
theorem rule_f5d37619ae8b_52 (e : Evidence) :
    review check_f5d37619ae8b_52 e = .conflict ↔ conflictFacts check_f5d37619ae8b_52 e :=
  conflict_iff check_f5d37619ae8b_52 e
example : tests check_f5d37619ae8b_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01641c6bb8da7357
原文节选
第二十五条（节选）　监事会主席和专职监事、派出监事不得在同一企业连任。
直接禁止行为
-/
def check_f2e590ff8ada_25 : Rule := ⟨.direct, "监事会主席和专职监事、派出监事", "", "在同一企业连任"⟩
theorem rule_f2e590ff8ada_25 (e : Evidence) :
    review check_f2e590ff8ada_25 e = .conflict ↔ conflictFacts check_f2e590ff8ada_25 e :=
  conflict_iff check_f2e590ff8ada_25 e
example : tests check_f2e590ff8ada_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c2511b77eae
原文节选
第十条（节选）　双方协商代表不得相互兼任。
直接禁止行为
-/
def check_4a1dbb6d9782_10 : Rule := ⟨.direct, "双方协商代表", "", "相互兼任"⟩
theorem rule_4a1dbb6d9782_10 (e : Evidence) :
    review check_4a1dbb6d9782_10 e = .conflict ↔ conflictFacts check_4a1dbb6d9782_10 e :=
  conflict_iff check_4a1dbb6d9782_10 e
example : tests check_4a1dbb6d9782_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019dad94578a1d80
原文节选
第十三条（节选）　企业职工代表大会在其职权范围内依法审议通过的决议和事项具有约束力，非经职工代表大会同意不得变更或者撤销。
直接禁止行为
-/
def check_29dc5e47fe27_13 : Rule := ⟨.direct, "企业职工代表大会在其职权范围内依法审议通过的决议和事项具有约束力，非经职工代表大会同意", "", "变更或者撤销"⟩
theorem rule_29dc5e47fe27_13 (e : Evidence) :
    review check_29dc5e47fe27_13 e = .conflict ↔ conflictFacts check_29dc5e47fe27_13 e :=
  conflict_iff check_29dc5e47fe27_13 e
example : tests check_29dc5e47fe27_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十四条（节选）　禁止在图书、报刊、音像制品、影视、网络等载体以及地域名称、企业名称、品牌商标、广告信息等方面出现否定中华民族共同体、诋毁民族风俗习惯、损害民族尊严、伤害民族感情等影响民族团结的内容。
直接禁止行为
-/
def check_097263a8fa0a_54 : Rule := ⟨.direct, "", "", "在图书、报刊、音像制品、影视、网络等载体以及地域名称、企业名称、品牌商标、广告信息等方面出现否定中华民族共同体、诋毁民族风俗习惯、损害民族尊严、伤害民族感情等影响民族团结的内容"⟩
theorem rule_097263a8fa0a_54 (e : Evidence) :
    review check_097263a8fa0a_54 e = .conflict ↔ conflictFacts check_097263a8fa0a_54 e :=
  conflict_iff check_097263a8fa0a_54 e
example : tests check_097263a8fa0a_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第五十五条（节选）　任何组织或者个人不得散布不利于民族团结的言论；
直接禁止行为
-/
def check_097263a8fa0a_55 : Rule := ⟨.direct, "任何组织或者个人", "", "散布不利于民族团结的言论"⟩
theorem rule_097263a8fa0a_55 (e : Evidence) :
    review check_097263a8fa0a_55 e = .conflict ↔ conflictFacts check_097263a8fa0a_55 e :=
  conflict_iff check_097263a8fa0a_55 e
example : tests check_097263a8fa0a_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第十一条（节选）　用人单位不得伪造、编造、隐瞒、藏匿工资支付台账。
直接禁止行为
-/
def check_fc13c1e6f29c_11 : Rule := ⟨.direct, "用人单位", "", "伪造、编造、隐瞒、藏匿工资支付台账"⟩
theorem rule_fc13c1e6f29c_11 (e : Evidence) :
    review check_fc13c1e6f29c_11 e = .conflict ↔ conflictFacts check_fc13c1e6f29c_11 e :=
  conflict_iff check_fc13c1e6f29c_11 e
example : tests check_fc13c1e6f29c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f03df53000
原文节选
第二十六条（节选）　严禁在体育健身活动中掺杂封建迷信、邪教、色情、暴力和赌博等违法行为。
直接禁止行为
-/
def check_1ed447b22618_26 : Rule := ⟨.direct, "", "", "在体育健身活动中掺杂封建迷信、邪教、色情、暴力和赌博等违法行为"⟩
theorem rule_1ed447b22618_26 (e : Evidence) :
    review check_1ed447b22618_26 e = .conflict ↔ conflictFacts check_1ed447b22618_26 e :=
  conflict_iff check_1ed447b22618_26 e
example : tests check_1ed447b22618_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3f5810182d7dbbbb608e5
原文节选
第八条（节选）　不得擅自改变公共图书馆的用途。
擅自行为限制
-/
def check_f58708f0fc6f_8 : Rule := ⟨.unilateral, "", "擅自", "改变公共图书馆的用途"⟩
theorem rule_f58708f0fc6f_8 (e : Evidence) :
    review check_f58708f0fc6f_8 e = .conflict ↔ conflictFacts check_f58708f0fc6f_8 e :=
  conflict_iff check_f58708f0fc6f_8 e
example : tests check_f58708f0fc6f_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289264084903
原文节选
第十七条（节选）　技防系统工程的发包人不得将技防系统工程发包给不符合国家规定条件的单位或者个人设计、施工、维修。
直接禁止行为
-/
def check_6747831494dc_17 : Rule := ⟨.direct, "技防系统工程的发包人", "", "将技防系统工程发包给不符合国家规定条件的单位或者个人设计、施工、维修"⟩
theorem rule_6747831494dc_17 (e : Evidence) :
    review check_6747831494dc_17 e = .conflict ↔ conflictFacts check_6747831494dc_17 e :=
  conflict_iff check_6747831494dc_17 e
example : tests check_6747831494dc_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区公司职工董事职工监事条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d6a13230ddc
原文节选
第十九条（节选）　职工董事、职工监事依照《中华人民共和国公司法》和公司章程行使职权，任何组织和个人不得压制、阻挠或者打击报复。
直接禁止行为
-/
def check_71d722be9832_19 : Rule := ⟨.direct, "职工董事、职工监事依照《中华人民共和国公司法》和公司章程行使职权，任何组织和个人", "", "压制、阻挠或者打击报复"⟩
theorem rule_71d722be9832_19 (e : Evidence) :
    review check_71d722be9832_19 e = .conflict ↔ conflictFacts check_71d722be9832_19 e :=
  conflict_iff check_71d722be9832_19 e
example : tests check_71d722be9832_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第十九条（节选）　公安机关各警种、单位和基层所队不得自行招聘辅警。
直接禁止行为
-/
def check_44d81e1be872_19 : Rule := ⟨.direct, "公安机关各警种、单位和基层所队", "", "自行招聘辅警"⟩
theorem rule_44d81e1be872_19 (e : Evidence) :
    review check_44d81e1be872_19 e = .conflict ↔ conflictFacts check_44d81e1be872_19 e :=
  conflict_iff check_44d81e1be872_19 e
example : tests check_44d81e1be872_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区公路工程质量监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c998412f89
原文节选
第十条（节选）　任何单位和个人不得任意压缩合同约定的勘察、设计、施工工期；
直接禁止行为
-/
def check_a1c634755d37_10 : Rule := ⟨.direct, "任何单位和个人", "", "任意压缩合同约定的勘察、设计、施工工期"⟩
theorem rule_a1c634755d37_10 (e : Evidence) :
    review check_a1c634755d37_10 e = .conflict ↔ conflictFacts check_a1c634755d37_10 e :=
  conflict_iff check_a1c634755d37_10 e
example : tests check_a1c634755d37_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cc1059c499b
原文节选
第二十二条（节选）　禁止生产经营假、劣种子。
直接禁止行为
-/
def check_f5708e579131_22 : Rule := ⟨.direct, "", "", "生产经营假、劣种子"⟩
theorem rule_f5708e579131_22 (e : Evidence) :
    review check_f5708e579131_22 e = .conflict ↔ conflictFacts check_f5708e579131_22 e :=
  conflict_iff check_f5708e579131_22 e
example : tests check_f5708e579131_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第三十六条（节选）　违法超限运输车辆和超过农村牧区公路限载、限高、限宽、限长标准的车辆，不得在农村牧区公路上行驶。
直接禁止行为
-/
def check_96b796410faf_36 : Rule := ⟨.direct, "违法超限运输车辆和超过农村牧区公路限载、限高、限宽、限长标准的车辆，", "", "在农村牧区公路上行驶"⟩
theorem rule_96b796410faf_36 (e : Evidence) :
    review check_96b796410faf_36 e = .conflict ↔ conflictFacts check_96b796410faf_36 e :=
  conflict_iff check_96b796410faf_36 e
example : tests check_96b796410faf_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区公路条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
原文节选
第五十四条（节选）　农村牧区公路建设、管理、养护和运营资金实行专款专用，任何单位和个人不得截留、挤占和挪用。
直接禁止行为
-/
def check_96b796410faf_54 : Rule := ⟨.direct, "农村牧区公路建设、管理、养护和运营资金实行专款专用，任何单位和个人", "", "截留、挤占和挪用"⟩
theorem rule_96b796410faf_54 (e : Evidence) :
    review check_96b796410faf_54 e = .conflict ↔ conflictFacts check_96b796410faf_54 e :=
  conflict_iff check_96b796410faf_54 e
example : tests check_96b796410faf_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第十七条（节选）　检测所需费用不得向供水单位和用水户收取。
直接禁止行为
-/
def check_0448ab8b6778_17 : Rule := ⟨.direct, "检测所需费用", "", "向供水单位和用水户收取"⟩
theorem rule_0448ab8b6778_17 (e : Evidence) :
    review check_0448ab8b6778_17 e = .conflict ↔ conflictFacts check_0448ab8b6778_17 e :=
  conflict_iff check_0448ab8b6778_17 e
example : tests check_0448ab8b6778_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农村牧区饮用水供水条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f158c077119
原文节选
第二十二条（节选）　禁止擅自改装、拆除或者迁移供水设施。
擅自行为限制
-/
def check_0448ab8b6778_22 : Rule := ⟨.unilateral, "", "擅自", "改装、拆除或者迁移供水设施"⟩
theorem rule_0448ab8b6778_22 (e : Evidence) :
    review check_0448ab8b6778_22 e = .conflict ↔ conflictFacts check_0448ab8b6778_22 e :=
  conflict_iff check_0448ab8b6778_22 e
example : tests check_0448ab8b6778_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第十二条（节选）　农牧业机械化主管部门及其所属的农牧业机械安全监督管理机构（以下简称农机监理机构）不得举办和参与举办拖拉机驾驶培训活动。
直接禁止行为
-/
def check_f030eb92fbd2_12 : Rule := ⟨.direct, "农牧业机械化主管部门及其所属的农牧业机械安全监督管理机构（以下简称农机监理机构）", "", "举办和参与举办拖拉机驾驶培训活动"⟩
theorem rule_f030eb92fbd2_12 (e : Evidence) :
    review check_f030eb92fbd2_12 e = .conflict ↔ conflictFacts check_f030eb92fbd2_12 e :=
  conflict_iff check_f030eb92fbd2_12 e
example : tests check_f030eb92fbd2_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区农用薄膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f1667e9755e
原文节选
第十七条（节选）　农用薄膜回收再利用企业、回收网点或者其他组织不得通过伪造台账、虚报数量等方式套取财政补贴资金。
直接禁止行为
-/
def check_9d63519564a1_17 : Rule := ⟨.direct, "农用薄膜回收再利用企业、回收网点或者其他组织", "", "通过伪造台账、虚报数量等方式套取财政补贴资金"⟩
theorem rule_9d63519564a1_17 (e : Evidence) :
    review check_9d63519564a1_17 e = .conflict ↔ conflictFacts check_9d63519564a1_17 e :=
  conflict_iff check_9d63519564a1_17 e
example : tests check_9d63519564a1_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d81807aa
原文节选
第五条（节选）　劳动保障行政部门实施监督检查，不得收取费用。
直接禁止行为
-/
def check_84d842b52e57_5 : Rule := ⟨.direct, "劳动保障行政部门实施监督检查，", "", "收取费用"⟩
theorem rule_84d842b52e57_5 (e : Evidence) :
    review check_84d842b52e57_5 e = .conflict ↔ conflictFacts check_84d842b52e57_5 e :=
  conflict_iff check_84d842b52e57_5 e
example : tests check_84d842b52e57_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第三十六条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_7af522fa468a_36 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_7af522fa468a_36 (e : Evidence) :
    review check_7af522fa468a_36 e = .conflict ↔ conflictFacts check_7af522fa468a_36 e :=
  conflict_iff check_7af522fa468a_36 e
example : tests check_7af522fa468a_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十条（节选）　正式代表候选人不得在本选区主持投票选举或者担任工作人员。
直接禁止行为
-/
def check_7af522fa468a_40 : Rule := ⟨.direct, "正式代表候选人", "", "在本选区主持投票选举或者担任工作人员"⟩
theorem rule_7af522fa468a_40 (e : Evidence) :
    review check_7af522fa468a_40 e = .conflict ↔ conflictFacts check_7af522fa468a_40 e :=
  conflict_iff check_7af522fa468a_40 e
example : tests check_7af522fa468a_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a299addfc73ef
原文节选
第四十六条（节选）　代表候选人的近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_7af522fa468a_46 : Rule := ⟨.direct, "代表候选人的近亲属", "", "担任监票人、计票人"⟩
theorem rule_7af522fa468a_46 (e : Evidence) :
    review check_7af522fa468a_46 e = .conflict ↔ conflictFacts check_7af522fa468a_46 e :=
  conflict_iff check_7af522fa468a_46 e
example : tests check_7af522fa468a_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十三条（节选）　核心区为保存完好的天然状态的生态系统以及珍稀、濒危动植物的集中分布地，任何单位和个人不得擅自进入核心区。
擅自行为限制
-/
def check_67ce7b90eb86_13 : Rule := ⟨.unilateral, "核心区为保存完好的天然状态的生态系统以及珍稀、濒危动植物的集中分布地，任何单位和个人", "擅自", "进入核心区"⟩
theorem rule_67ce7b90eb86_13 (e : Evidence) :
    review check_67ce7b90eb86_13 e = .conflict ↔ conflictFacts check_67ce7b90eb86_13 e :=
  conflict_iff check_67ce7b90eb86_13 e
example : tests check_67ce7b90eb86_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第十五条（节选）　保护区内禁止迁入新的住户。
直接禁止行为
-/
def check_67ce7b90eb86_15 : Rule := ⟨.direct, "保护区内", "", "迁入新的住户"⟩
theorem rule_67ce7b90eb86_15 (e : Evidence) :
    review check_67ce7b90eb86_15 e = .conflict ↔ conflictFacts check_67ce7b90eb86_15 e :=
  conflict_iff check_67ce7b90eb86_15 e
example : tests check_67ce7b90eb86_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第二十六条（节选）　在核心区和缓冲区内，不得建设任何生产经营设施。
直接禁止行为
-/
def check_67ce7b90eb86_26 : Rule := ⟨.direct, "在核心区和缓冲区内，", "", "建设任何生产经营设施"⟩
theorem rule_67ce7b90eb86_26 (e : Evidence) :
    review check_67ce7b90eb86_26 e = .conflict ↔ conflictFacts check_67ce7b90eb86_26 e :=
  conflict_iff check_67ce7b90eb86_26 e
example : tests check_67ce7b90eb86_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第二十五条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_66d365ca3cf3_25 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_66d365ca3cf3_25 (e : Evidence) :
    review check_66d365ca3cf3_25 e = .conflict ↔ conflictFacts check_66d365ca3cf3_25 e :=
  conflict_iff check_66d365ca3cf3_25 e
example : tests check_66d365ca3cf3_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b349af3f65
原文节选
第三十条（节选）　每日十二时至十四时三十分、十八时至次日八时，不得在已竣工交付使用的住宅楼内进行产生噪声污染的室内装修、家具加工。
直接禁止行为
-/
def check_66d365ca3cf3_30 : Rule := ⟨.direct, "每日十二时至十四时三十分、十八时至次日八时，", "", "在已竣工交付使用的住宅楼内进行产生噪声污染的室内装修、家具加工"⟩
theorem rule_66d365ca3cf3_30 (e : Evidence) :
    review check_66d365ca3cf3_30 e = .conflict ↔ conflictFacts check_66d365ca3cf3_30 e :=
  conflict_iff check_66d365ca3cf3_30 e
example : tests check_66d365ca3cf3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第二十五条（节选）　禁止生产、销售、使用不符合国家标准的农用薄膜。
直接禁止行为
-/
def check_36263f3e8730_25 : Rule := ⟨.direct, "", "", "生产、销售、使用不符合国家标准的农用薄膜"⟩
theorem rule_36263f3e8730_25 (e : Evidence) :
    review check_36263f3e8730_25 e = .conflict ↔ conflictFacts check_36263f3e8730_25 e :=
  conflict_iff check_36263f3e8730_25 e
example : tests check_36263f3e8730_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三十三条（节选）　禁止将危险废物混入生活垃圾或者其他废物贮存、运输。
直接禁止行为
-/
def check_36263f3e8730_33 : Rule := ⟨.direct, "", "", "将危险废物混入生活垃圾或者其他废物贮存、运输"⟩
theorem rule_36263f3e8730_33 (e : Evidence) :
    review check_36263f3e8730_33 e = .conflict ↔ conflictFacts check_36263f3e8730_33 e :=
  conflict_iff check_36263f3e8730_33 e
example : tests check_36263f3e8730_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第三十八条（节选）　不具备资质的单位、个人不得从事废弃电器电子产品拆解、利用、处置等经营活动。
直接禁止行为
-/
def check_36263f3e8730_38 : Rule := ⟨.direct, "不具备资质的单位、个人", "", "从事废弃电器电子产品拆解、利用、处置等经营活动"⟩
theorem rule_36263f3e8730_38 (e : Evidence) :
    review check_36263f3e8730_38 e = .conflict ↔ conflictFacts check_36263f3e8730_38 e :=
  conflict_iff check_36263f3e8730_38 e
example : tests check_36263f3e8730_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b42aba3246
原文节选
第四十九条（节选）　禁止以任何方式进口固体废物。
直接禁止行为
-/
def check_36263f3e8730_49 : Rule := ⟨.direct, "", "", "以任何方式进口固体废物"⟩
theorem rule_36263f3e8730_49 (e : Evidence) :
    review check_36263f3e8730_49 e = .conflict ↔ conflictFacts check_36263f3e8730_49 e :=
  conflict_iff check_36263f3e8730_49 e
example : tests check_36263f3e8730_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee9fce2e6d
原文节选
第十七条（节选）　由房屋征收部门设立专户存储、专款专用，不得挪作他用。
直接禁止行为
-/
def check_ffa789dfe62e_17 : Rule := ⟨.direct, "由房屋征收部门设立专户存储、专款专用，", "", "挪作他用"⟩
theorem rule_ffa789dfe62e_17 (e : Evidence) :
    review check_ffa789dfe62e_17 e = .conflict ↔ conflictFacts check_ffa789dfe62e_17 e :=
  conflict_iff check_ffa789dfe62e_17 e
example : tests check_ffa789dfe62e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b3cdf77418
原文节选
第二十七条（节选）　实施风险管控、修复活动不得对土壤和周边环境造成新的污染。
直接禁止行为
-/
def check_9e57b1f6a8cd_27 : Rule := ⟨.direct, "实施风险管控、修复活动", "", "对土壤和周边环境造成新的污染"⟩
theorem rule_9e57b1f6a8cd_27 (e : Evidence) :
    review check_9e57b1f6a8cd_27 e = .conflict ↔ conflictFacts check_9e57b1f6a8cd_27 e :=
  conflict_iff check_9e57b1f6a8cd_27 e
example : tests check_9e57b1f6a8cd_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第二十七条（节选）　禁止在集中式地下水饮用水水源地建设需要取水的地热能开发利用项目。
直接禁止行为
-/
def check_68fb8c479f28_27 : Rule := ⟨.direct, "", "", "在集中式地下水饮用水水源地建设需要取水的地热能开发利用项目"⟩
theorem rule_68fb8c479f28_27 (e : Evidence) :
    review check_68fb8c479f28_27 e = .conflict ↔ conflictFacts check_68fb8c479f28_27 e :=
  conflict_iff check_68fb8c479f28_27 e
example : tests check_68fb8c479f28_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十条（节选）　有固定门店的餐饮服务经营者不得主动向消费者提供一次性餐具。
直接禁止行为
-/
def check_e14b1fca1121_20 : Rule := ⟨.direct, "有固定门店的餐饮服务经营者", "", "主动向消费者提供一次性餐具"⟩
theorem rule_e14b1fca1121_20 (e : Evidence) :
    review check_e14b1fca1121_20 e = .conflict ↔ conflictFacts check_e14b1fca1121_20 e :=
  conflict_iff check_e14b1fca1121_20 e
example : tests check_e14b1fca1121_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第二十六条（节选）　禁止随意倾倒、抛撒、堆放或者焚烧生活垃圾。
直接禁止行为
-/
def check_e14b1fca1121_26 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、堆放或者焚烧生活垃圾"⟩
theorem rule_e14b1fca1121_26 (e : Evidence) :
    review check_e14b1fca1121_26 e = .conflict ↔ conflictFacts check_e14b1fca1121_26 e :=
  conflict_iff check_e14b1fca1121_26 e
example : tests check_e14b1fca1121_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d9438a354323e
原文节选
第三十二条（节选）　禁止将危险废物提供给无危险废物经营许可证的单位或者其他生产经营者。
直接禁止行为
-/
def check_e14b1fca1121_32 : Rule := ⟨.direct, "", "", "将危险废物提供给无危险废物经营许可证的单位或者其他生产经营者"⟩
theorem rule_e14b1fca1121_32 (e : Evidence) :
    review check_e14b1fca1121_32 e = .conflict ↔ conflictFacts check_e14b1fca1121_32 e :=
  conflict_iff check_e14b1fca1121_32 e
example : tests check_e14b1fca1121_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十五条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_cb61adabdd67_35 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_cb61adabdd67_35 (e : Evidence) :
    review check_cb61adabdd67_35 e = .conflict ↔ conflictFacts check_cb61adabdd67_35 e :=
  conflict_iff check_cb61adabdd67_35 e
example : tests check_cb61adabdd67_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第三十八条（节选）　转让国有土地使用权，不得擅自改变原出让合同的规划条件。
擅自行为限制
-/
def check_cb61adabdd67_38 : Rule := ⟨.unilateral, "转让国有土地使用权，", "擅自", "改变原出让合同的规划条件"⟩
theorem rule_cb61adabdd67_38 (e : Evidence) :
    review check_cb61adabdd67_38 e = .conflict ↔ conflictFacts check_cb61adabdd67_38 e :=
  conflict_iff check_cb61adabdd67_38 e
example : tests check_cb61adabdd67_38 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
原文节选
第十二条（节选）　在集中供热管网覆盖的区域，不得新建分散燃煤锅炉；
直接禁止行为
-/
def check_bf8296c44935_12 : Rule := ⟨.direct, "在集中供热管网覆盖的区域，", "", "新建分散燃煤锅炉"⟩
theorem rule_bf8296c44935_12 (e : Evidence) :
    review check_bf8296c44935_12 e = .conflict ↔ conflictFacts check_bf8296c44935_12 e :=
  conflict_iff check_bf8296c44935_12 e
example : tests check_bf8296c44935_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第十六条（节选）　在历史文化街区和历史建筑保护范围内进行建设活动，不得减少原有的绿地面积。
直接禁止行为
-/
def check_06852a159302_16 : Rule := ⟨.direct, "在历史文化街区和历史建筑保护范围内进行建设活动，", "", "减少原有的绿地面积"⟩
theorem rule_06852a159302_16 (e : Evidence) :
    review check_06852a159302_16 e = .conflict ↔ conflictFacts check_06852a159302_16 e :=
  conflict_iff check_06852a159302_16 e
example : tests check_06852a159302_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51dc9a756fe3
原文节选
第二十四条（节选）　推广采用滴灌、微灌等节水灌溉方式，不得采用漫灌等高耗水灌溉方式。
直接禁止行为
-/
def check_06852a159302_24 : Rule := ⟨.direct, "推广采用滴灌、微灌等节水灌溉方式，", "", "采用漫灌等高耗水灌溉方式"⟩
theorem rule_06852a159302_24 (e : Evidence) :
    review check_06852a159302_24 e = .conflict ↔ conflictFacts check_06852a159302_24 e :=
  conflict_iff check_06852a159302_24 e
example : tests check_06852a159302_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第十九条（节选）　被淘汰的设备和产品，不得转让给他人使用。
直接禁止行为
-/
def check_d4b55fb3a4a9_19 : Rule := ⟨.direct, "被淘汰的设备和产品，", "", "转让给他人使用"⟩
theorem rule_d4b55fb3a4a9_19 (e : Evidence) :
    review check_d4b55fb3a4a9_19 e = .conflict ↔ conflictFacts check_d4b55fb3a4a9_19 e :=
  conflict_iff check_d4b55fb3a4a9_19 e
example : tests check_d4b55fb3a4a9_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第四十三条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_d4b55fb3a4a9_43 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_d4b55fb3a4a9_43 (e : Evidence) :
    review check_d4b55fb3a4a9_43 e = .conflict ↔ conflictFacts check_d4b55fb3a4a9_43 e :=
  conflict_iff check_d4b55fb3a4a9_43 e
example : tests check_d4b55fb3a4a9_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056af25df73ae
原文节选
第六十条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_d4b55fb3a4a9_60 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_d4b55fb3a4a9_60 (e : Evidence) :
    review check_d4b55fb3a4a9_60 e = .conflict ↔ conflictFacts check_d4b55fb3a4a9_60 e :=
  conflict_iff check_d4b55fb3a4a9_60 e
example : tests check_d4b55fb3a4a9_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区奶业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae178e962223
原文节选
第二十六条（节选）　禁止恶意串通或者采取其他不正当手段收购生鲜乳。
直接禁止行为
-/
def check_2c16d4a8301a_26 : Rule := ⟨.direct, "", "", "恶意串通或者采取其他不正当手段收购生鲜乳"⟩
theorem rule_2c16d4a8301a_26 (e : Evidence) :
    review check_2c16d4a8301a_26 e = .conflict ↔ conflictFacts check_2c16d4a8301a_26 e :=
  conflict_iff check_2c16d4a8301a_26 e
example : tests check_2c16d4a8301a_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十四条（节选）　禁止在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_2e018201071f_44 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_2e018201071f_44 (e : Evidence) :
    review check_2e018201071f_44 e = .conflict ↔ conflictFacts check_2e018201071f_44 e :=
  conflict_iff check_2e018201071f_44 e
example : tests check_2e018201071f_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170cdae48016d8b
原文节选
第四十八条（节选）　宗教财产受法律保护，任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分。
直接禁止行为
-/
def check_2e018201071f_48 : Rule := ⟨.direct, "宗教财产受法律保护，任何组织或者个人", "", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分"⟩
theorem rule_2e018201071f_48 (e : Evidence) :
    review check_2e018201071f_48 e = .conflict ↔ conflictFacts check_2e018201071f_48 e :=
  conflict_iff check_2e018201071f_48 e
example : tests check_2e018201071f_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第十四条（节选）　承包方在承包期内自愿交回承包地的，在承包期内不得再要求承包土地。
直接禁止行为
-/
def check_b4e427d19eb2_14 : Rule := ⟨.direct, "承包方在承包期内自愿交回承包地的，在承包期内", "", "再要求承包土地"⟩
theorem rule_b4e427d19eb2_14 (e : Evidence) :
    review check_b4e427d19eb2_14 e = .conflict ↔ conflictFacts check_b4e427d19eb2_14 e :=
  conflict_iff check_b4e427d19eb2_14 e
example : tests check_b4e427d19eb2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534c10c693d8d
原文节选
第四十三条（节选）　不足百分之五的，不得再增加机动地；
直接禁止行为
-/
def check_b4e427d19eb2_43 : Rule := ⟨.direct, "不足百分之五的，", "", "再增加机动地"⟩
theorem rule_b4e427d19eb2_43 (e : Evidence) :
    review check_b4e427d19eb2_43 e = .conflict ↔ conflictFacts check_b4e427d19eb2_43 e :=
  conflict_iff check_b4e427d19eb2_43 e
example : tests check_b4e427d19eb2_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009256412e09
原文节选
第十九条（节选）　永久基本农田重点用于粮食生产，不得转为林地、草地、园地等其他农用地以及农业设施建设用地。
直接禁止行为
-/
def check_6e04ed47fe64_19 : Rule := ⟨.direct, "永久基本农田重点用于粮食生产，", "", "转为林地、草地、园地等其他农用地以及农业设施建设用地"⟩
theorem rule_6e04ed47fe64_19 (e : Evidence) :
    review check_6e04ed47fe64_19 e = .conflict ↔ conflictFacts check_6e04ed47fe64_19 e :=
  conflict_iff check_6e04ed47fe64_19 e
example : tests check_6e04ed47fe64_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第五十四条（节选）　保护妇女的婚姻自主权，禁止包办、买卖婚姻和其他干涉婚姻自由的行为。
直接禁止行为
-/
def check_f4b089e6a679_54 : Rule := ⟨.direct, "保护妇女的婚姻自主权，", "", "包办、买卖婚姻和其他干涉婚姻自由的行为"⟩
theorem rule_f4b089e6a679_54 (e : Evidence) :
    review check_f4b089e6a679_54 e = .conflict ↔ conflictFacts check_f4b089e6a679_54 e :=
  conflict_iff check_f4b089e6a679_54 e
example : tests check_f4b089e6a679_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十五条（节选）　工会所属的为职工服务的企业、事业单位，其隶属关系不得随意改变。
直接禁止行为
-/
def check_f543a1a9dfc6_45 : Rule := ⟨.direct, "工会所属的为职工服务的企业、事业单位，其隶属关系", "", "随意改变"⟩
theorem rule_f543a1a9dfc6_45 (e : Evidence) :
    review check_f543a1a9dfc6_45 e = .conflict ↔ conflictFacts check_f543a1a9dfc6_45 e :=
  conflict_iff check_f543a1a9dfc6_45 e
example : tests check_f543a1a9dfc6_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第四十六条（节选）　工会所有的财产、经费和政府拨给工会使用的不动产，任何组织和个人不得侵占、挪用和任意调拨。
直接禁止行为
-/
def check_f543a1a9dfc6_46 : Rule := ⟨.direct, "工会所有的财产、经费和政府拨给工会使用的不动产，任何组织和个人", "", "侵占、挪用和任意调拨"⟩
theorem rule_f543a1a9dfc6_46 (e : Evidence) :
    review check_f543a1a9dfc6_46 e = .conflict ↔ conflictFacts check_f543a1a9dfc6_46 e :=
  conflict_iff check_f543a1a9dfc6_46 e
example : tests check_f543a1a9dfc6_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第十三条（节选）　其他任何组织或者个人不得指定、委派或者撤换嘎查村民选举委员会主任和委员。
直接禁止行为
-/
def check_701d4899eb57_13 : Rule := ⟨.direct, "其他任何组织或者个人", "", "指定、委派或者撤换嘎查村民选举委员会主任和委员"⟩
theorem rule_701d4899eb57_13 (e : Evidence) :
    review check_701d4899eb57_13 e = .conflict ↔ conflictFacts check_701d4899eb57_13 e :=
  conflict_iff check_701d4899eb57_13 e
example : tests check_701d4899eb57_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b62ba69060ac7
原文节选
第二十七条（节选）　嘎查村民委员会成员候选人及其近亲属不得参与选举大会的组织工作。
直接禁止行为
-/
def check_701d4899eb57_27 : Rule := ⟨.direct, "嘎查村民委员会成员候选人及其近亲属", "", "参与选举大会的组织工作"⟩
theorem rule_701d4899eb57_27 (e : Evidence) :
    review check_701d4899eb57_27 e = .conflict ↔ conflictFacts check_701d4899eb57_27 e :=
  conflict_iff check_701d4899eb57_27 e
example : tests check_701d4899eb57_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二十四条（节选）　经营者不得自行保留消费者的照片和底片。
直接禁止行为
-/
def check_ea70e8b522a3_24 : Rule := ⟨.direct, "经营者", "", "自行保留消费者的照片和底片"⟩
theorem rule_ea70e8b522a3_24 (e : Evidence) :
    review check_ea70e8b522a3_24 e = .conflict ↔ conflictFacts check_ea70e8b522a3_24 e :=
  conflict_iff check_ea70e8b522a3_24 e
example : tests check_ea70e8b522a3_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十一条（节选）　药品上市许可持有人、药品生产企业、药品批发企业设立的办事机构或者委派的销售人员不得擅自存放药品或者进行现货销售活动。
擅自行为限制
-/
def check_a3bd5ca8520a_11 : Rule := ⟨.unilateral, "药品上市许可持有人、药品生产企业、药品批发企业设立的办事机构或者委派的销售人员", "擅自", "存放药品或者进行现货销售活动"⟩
theorem rule_a3bd5ca8520a_11 (e : Evidence) :
    review check_a3bd5ca8520a_11 e = .conflict ↔ conflictFacts check_a3bd5ca8520a_11 e :=
  conflict_iff check_a3bd5ca8520a_11 e
example : tests check_a3bd5ca8520a_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第十五条（节选）　苏木乡镇卫生院不得再委托他人进行药品代购。
直接禁止行为
-/
def check_a3bd5ca8520a_15 : Rule := ⟨.direct, "苏木乡镇卫生院", "", "再委托他人进行药品代购"⟩
theorem rule_a3bd5ca8520a_15 (e : Evidence) :
    review check_a3bd5ca8520a_15 e = .conflict ↔ conflictFacts check_a3bd5ca8520a_15 e :=
  conflict_iff check_a3bd5ca8520a_15 e
example : tests check_a3bd5ca8520a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国药品管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7b5cb3e937c0
原文节选
第二十九条（节选）　禁止在药品交易会现场及周围从事现货购销活动和发放虚假广告。
直接禁止行为
-/
def check_a3bd5ca8520a_29 : Rule := ⟨.direct, "", "", "在药品交易会现场及周围从事现货购销活动和发放虚假广告"⟩
theorem rule_a3bd5ca8520a_29 (e : Evidence) :
    review check_a3bd5ca8520a_29 e = .conflict ↔ conflictFacts check_a3bd5ca8520a_29 e :=
  conflict_iff check_a3bd5ca8520a_29 e
example : tests check_a3bd5ca8520a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第三十三条（节选）　低速载货汽车、三轮汽车不得进入高速公路、城市快速路通行。
直接禁止行为
-/
def check_01492ff1935c_33 : Rule := ⟨.direct, "低速载货汽车、三轮汽车", "", "进入高速公路、城市快速路通行"⟩
theorem rule_01492ff1935c_33 (e : Evidence) :
    review check_01492ff1935c_33 e = .conflict ↔ conflictFacts check_01492ff1935c_33 e :=
  conflict_iff check_01492ff1935c_33 e
example : tests check_01492ff1935c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第四十条（节选）　设有乘客站立区的城市客车不得从事公路旅客运输。
直接禁止行为
-/
def check_01492ff1935c_40 : Rule := ⟨.direct, "设有乘客站立区的城市客车", "", "从事公路旅客运输"⟩
theorem rule_01492ff1935c_40 (e : Evidence) :
    review check_01492ff1935c_40 e = .conflict ↔ conflictFacts check_01492ff1935c_40 e :=
  conflict_iff check_01492ff1935c_40 e
example : tests check_01492ff1935c_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十一条（节选）　规划保留区内，不得建设与防洪无关的工矿工程设施和其他建设项目及扩展居民区；
直接禁止行为
-/
def check_0f110ce352aa_11 : Rule := ⟨.direct, "规划保留区内，", "", "建设与防洪无关的工矿工程设施和其他建设项目及扩展居民区"⟩
theorem rule_0f110ce352aa_11 (e : Evidence) :
    review check_0f110ce352aa_11 e = .conflict ↔ conflictFacts check_0f110ce352aa_11 e :=
  conflict_iff check_0f110ce352aa_11 e
example : tests check_0f110ce352aa_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e8eda7e0b
原文节选
第十八条（节选）　禁止围垦河道、库区及蓄滞洪区。
直接禁止行为
-/
def check_0f110ce352aa_18 : Rule := ⟨.direct, "", "", "围垦河道、库区及蓄滞洪区"⟩
theorem rule_0f110ce352aa_18 (e : Evidence) :
    review check_0f110ce352aa_18 e = .conflict ↔ conflictFacts check_0f110ce352aa_18 e :=
  conflict_iff check_0f110ce352aa_18 e
example : tests check_0f110ce352aa_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第四十四条（节选）　禁止使用国家明令淘汰的工艺、设备和产品。
直接禁止行为
-/
def check_ef5c8663406c_44 : Rule := ⟨.direct, "", "", "使用国家明令淘汰的工艺、设备和产品"⟩
theorem rule_ef5c8663406c_44 (e : Evidence) :
    review check_ef5c8663406c_44 e = .conflict ↔ conflictFacts check_ef5c8663406c_44 e :=
  conflict_iff check_ef5c8663406c_44 e
example : tests check_ef5c8663406c_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区建设国家重要能源和战略资源基地促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcdb7c792825
原文节选
第五十二条（节选）　综合利用企业不得利用含有稀土的二次资源以外的稀土产品作为原料从事冶炼分离生产活动。
直接禁止行为
-/
def check_ef5c8663406c_52 : Rule := ⟨.direct, "综合利用企业", "", "利用含有稀土的二次资源以外的稀土产品作为原料从事冶炼分离生产活动"⟩
theorem rule_ef5c8663406c_52 (e : Evidence) :
    review check_ef5c8663406c_52 e = .conflict ↔ conflictFacts check_ef5c8663406c_52 e :=
  conflict_iff check_ef5c8663406c_52 e
example : tests check_ef5c8663406c_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区建设我国北方重要生态安全屏障促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fc68a706269a
原文节选
第十一条（节选）　基本草原一经划定不得随意调整；
直接禁止行为
-/
def check_32c322bcd58d_11 : Rule := ⟨.direct, "基本草原一经划定", "", "随意调整"⟩
theorem rule_32c322bcd58d_11 (e : Evidence) :
    review check_32c322bcd58d_11 e = .conflict ↔ conflictFacts check_32c322bcd58d_11 e :=
  conflict_iff check_32c322bcd58d_11 e
example : tests check_32c322bcd58d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534ae45647f3a
原文节选
第十五条（节选）　禁止组织未成年人参与抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_14c79919037a_15 : Rule := ⟨.direct, "", "", "组织未成年人参与抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_14c79919037a_15 (e : Evidence) :
    review check_14c79919037a_15 e = .conflict ↔ conflictFacts check_14c79919037a_15 e :=
  conflict_iff check_14c79919037a_15 e
example : tests check_14c79919037a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第二十一条（节选）　幼儿园不得教授小学阶段的教育内容。
直接禁止行为
-/
def check_b3f9693070ff_21 : Rule := ⟨.direct, "幼儿园", "", "教授小学阶段的教育内容"⟩
theorem rule_b3f9693070ff_21 (e : Evidence) :
    review check_b3f9693070ff_21 e = .conflict ↔ conflictFacts check_b3f9693070ff_21 e :=
  conflict_iff check_b3f9693070ff_21 e
example : tests check_b3f9693070ff_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909118e9de724d
原文节选
第六十一条（节选）　自然人的个人信息受法律保护，任何组织、个人不得侵害自然人的个人信息权益。
直接禁止行为
-/
def check_dcd531c30732_61 : Rule := ⟨.direct, "自然人的个人信息受法律保护，任何组织、个人", "", "侵害自然人的个人信息权益"⟩
theorem rule_dcd531c30732_61 (e : Evidence) :
    review check_dcd531c30732_61 e = .conflict ↔ conflictFacts check_dcd531c30732_61 e :=
  conflict_iff check_dcd531c30732_61 e
example : tests check_dcd531c30732_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第三十三条（节选）　文物收藏单位不得收藏来源不明或者不合法的文物。
直接禁止行为
-/
def check_7a8372014cb8_33 : Rule := ⟨.direct, "文物收藏单位", "", "收藏来源不明或者不合法的文物"⟩
theorem rule_7a8372014cb8_33 (e : Evidence) :
    review check_7a8372014cb8_33 e = .conflict ↔ conflictFacts check_7a8372014cb8_33 e :=
  conflict_iff check_7a8372014cb8_33 e
example : tests check_7a8372014cb8_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第七条（节选）　禁止出租或者变相出租无线电频率。
直接禁止行为
-/
def check_d214ececace4_7 : Rule := ⟨.direct, "", "", "出租或者变相出租无线电频率"⟩
theorem rule_d214ececace4_7 (e : Evidence) :
    review check_d214ececace4_7 e = .conflict ↔ conflictFacts check_d214ececace4_7 e :=
  conflict_iff check_d214ececace4_7 e
example : tests check_d214ececace4_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7dc7e6909e5
原文节选
第二十三条（节选）　维修无线电发射设备，不得改变无线电管理机构核准的技术指标。
直接禁止行为
-/
def check_d214ececace4_23 : Rule := ⟨.direct, "维修无线电发射设备，", "", "改变无线电管理机构核准的技术指标"⟩
theorem rule_d214ececace4_23 (e : Evidence) :
    review check_d214ececace4_23 e = .conflict ↔ conflictFacts check_d214ececace4_23 e :=
  conflict_iff check_d214ececace4_23 e
example : tests check_d214ececace4_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第十条（节选）　在林木种质资源库、林木种质资源保护区或者保护地内不得擅自进行有害于种质资源的试验。
擅自行为限制
-/
def check_740fc5c5dd7d_10 : Rule := ⟨.unilateral, "在林木种质资源库、林木种质资源保护区或者保护地内", "擅自", "进行有害于种质资源的试验"⟩
theorem rule_740fc5c5dd7d_10 (e : Evidence) :
    review check_740fc5c5dd7d_10 e = .conflict ↔ conflictFacts check_740fc5c5dd7d_10 e :=
  conflict_iff check_740fc5c5dd7d_10 e
example : tests check_740fc5c5dd7d_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十一条（节选）　禁止生产、经营和使用假、劣林木种子。
直接禁止行为
-/
def check_740fc5c5dd7d_21 : Rule := ⟨.direct, "", "", "生产、经营和使用假、劣林木种子"⟩
theorem rule_740fc5c5dd7d_21 (e : Evidence) :
    review check_740fc5c5dd7d_21 e = .conflict ↔ conflictFacts check_740fc5c5dd7d_21 e :=
  conflict_iff check_740fc5c5dd7d_21 e
example : tests check_740fc5c5dd7d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第二十三条（节选）　林业和草原主管部门、林木种子管理机构及其工作人员不得参与和从事林木种子生产、经营活动；
直接禁止行为
-/
def check_740fc5c5dd7d_23 : Rule := ⟨.direct, "林业和草原主管部门、林木种子管理机构及其工作人员", "", "参与和从事林木种子生产、经营活动"⟩
theorem rule_740fc5c5dd7d_23 (e : Evidence) :
    review check_740fc5c5dd7d_23 e = .conflict ↔ conflictFacts check_740fc5c5dd7d_23 e :=
  conflict_iff check_740fc5c5dd7d_23 e
example : tests check_740fc5c5dd7d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181806a99b401806fb5d1003f28
原文节选
第十二条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争和其他影响营商环境的行为。
直接禁止行为
-/
def check_b8d13eb8ca14_12 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争和其他影响营商环境的行为"⟩
theorem rule_b8d13eb8ca14_12 (e : Evidence) :
    review check_b8d13eb8ca14_12 e = .conflict ↔ conflictFacts check_b8d13eb8ca14_12 e :=
  conflict_iff check_b8d13eb8ca14_12 e
example : tests check_b8d13eb8ca14_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018541f2142c31de
原文节选
第三十条（节选）　禁止篡改、损毁、伪造档案。
直接禁止行为
-/
def check_83290b3f8b79_30 : Rule := ⟨.direct, "", "", "篡改、损毁、伪造档案"⟩
theorem rule_83290b3f8b79_30 (e : Evidence) :
    review check_83290b3f8b79_30 e = .conflict ↔ conflictFacts check_83290b3f8b79_30 e :=
  conflict_iff check_83290b3f8b79_30 e
example : tests check_83290b3f8b79_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第十条（节选）　各级人民政府及其有关部门不得另行制定市场准入性质的负面清单。
直接禁止行为
-/
def check_0905180b55ea_10 : Rule := ⟨.direct, "各级人民政府及其有关部门", "", "另行制定市场准入性质的负面清单"⟩
theorem rule_0905180b55ea_10 (e : Evidence) :
    review check_0905180b55ea_10 e = .conflict ↔ conflictFacts check_0905180b55ea_10 e :=
  conflict_iff check_0905180b55ea_10 e
example : tests check_0905180b55ea_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b359211460e0b
原文节选
第四十三条（节选）　不得以任何名义收取清单之外的费用。
直接禁止行为
-/
def check_0905180b55ea_43 : Rule := ⟨.direct, "", "", "以任何名义收取清单之外的费用"⟩
theorem rule_0905180b55ea_43 (e : Evidence) :
    review check_0905180b55ea_43 e = .conflict ↔ conflictFacts check_0905180b55ea_43 e :=
  conflict_iff check_0905180b55ea_43 e
example : tests check_0905180b55ea_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
原文节选
第三十六条（节选）　禁止餐饮、洗浴、洗涤、洗车经营者直接向雨水排放系统、河道等外环境排放污水。
直接禁止行为
-/
def check_1e405dbf05f4_36 : Rule := ⟨.direct, "", "", "餐饮、洗浴、洗涤、洗车经营者直接向雨水排放系统、河道等外环境排放污水"⟩
theorem rule_1e405dbf05f4_36 (e : Evidence) :
    review check_1e405dbf05f4_36 e = .conflict ↔ conflictFacts check_1e405dbf05f4_36 e :=
  conflict_iff check_1e405dbf05f4_36 e
example : tests check_1e405dbf05f4_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第十二条（节选）　禁止围垦河道。
直接禁止行为
-/
def check_9e9a8bd937d9_12 : Rule := ⟨.direct, "", "", "围垦河道"⟩
theorem rule_9e9a8bd937d9_12 (e : Evidence) :
    review check_9e9a8bd937d9_12 e = .conflict ↔ conflictFacts check_9e9a8bd937d9_12 e :=
  conflict_iff check_9e9a8bd937d9_12 e
example : tests check_9e9a8bd937d9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区河湖保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f4ef75e2f89
原文节选
第十四条（节选）　光伏电站、风力发电等项目不得在河道、湖泊、水库内建设。
直接禁止行为
-/
def check_9e9a8bd937d9_14 : Rule := ⟨.direct, "光伏电站、风力发电等项目", "", "在河道、湖泊、水库内建设"⟩
theorem rule_9e9a8bd937d9_14 (e : Evidence) :
    review check_9e9a8bd937d9_14 e = .conflict ↔ conflictFacts check_9e9a8bd937d9_14 e :=
  conflict_iff check_9e9a8bd937d9_14 e
example : tests check_9e9a8bd937d9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二十五条（节选）　测绘项目的发包单位不得向不具有相应测绘资质等级的单位发包或者迫使测绘单位低于测绘成本承包。
直接禁止行为
-/
def check_4b2772e0d3f8_25 : Rule := ⟨.direct, "测绘项目的发包单位", "", "向不具有相应测绘资质等级的单位发包或者迫使测绘单位低于测绘成本承包"⟩
theorem rule_4b2772e0d3f8_25 (e : Evidence) :
    review check_4b2772e0d3f8_25 e = .conflict ↔ conflictFacts check_4b2772e0d3f8_25 e :=
  conflict_iff check_4b2772e0d3f8_25 e
example : tests check_4b2772e0d3f8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第四十条（节选）　普通地图不得刊登广告。
直接禁止行为
-/
def check_4b2772e0d3f8_40 : Rule := ⟨.direct, "普通地图", "", "刊登广告"⟩
theorem rule_4b2772e0d3f8_40 (e : Evidence) :
    review check_4b2772e0d3f8_40 e = .conflict ↔ conflictFacts check_4b2772e0d3f8_40 e :=
  conflict_iff check_4b2772e0d3f8_40 e
example : tests check_4b2772e0d3f8_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第三十九条（节选）　禁止在公共门厅、疏散走道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电。
直接禁止行为
-/
def check_f1006d1b24f5_39 : Rule := ⟨.direct, "", "", "在公共门厅、疏散走道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电"⟩
theorem rule_f1006d1b24f5_39 (e : Evidence) :
    review check_f1006d1b24f5_39 e = .conflict ↔ conflictFacts check_f1006d1b24f5_39 e :=
  conflict_iff check_f1006d1b24f5_39 e
example : tests check_f1006d1b24f5_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534bc611a7f79
原文节选
第五十九条（节选）　消防车和消防设施设备，不得用于与消防和应急救援工作无关的事项。
直接禁止行为
-/
def check_f1006d1b24f5_59 : Rule := ⟨.direct, "消防车和消防设施设备，", "", "用于与消防和应急救援工作无关的事项"⟩
theorem rule_f1006d1b24f5_59 (e : Evidence) :
    review check_f1006d1b24f5_59 e = .conflict ↔ conflictFacts check_f1006d1b24f5_59 e :=
  conflict_iff check_f1006d1b24f5_59 e
example : tests check_f1006d1b24f5_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第四条（节选）　禁止任何乱采、滥挖破坏煤炭资源的行为。
直接禁止行为
-/
def check_907ec407a9dd_4 : Rule := ⟨.direct, "", "", "任何乱采、滥挖破坏煤炭资源的行为"⟩
theorem rule_907ec407a9dd_4 (e : Evidence) :
    review check_907ec407a9dd_4 e = .conflict ↔ conflictFacts check_907ec407a9dd_4 e :=
  conflict_iff check_907ec407a9dd_4 e
example : tests check_907ec407a9dd_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第九条（节选）　禁止在生态保护红线内草原区规划煤炭开发项目。
直接禁止行为
-/
def check_907ec407a9dd_9 : Rule := ⟨.direct, "", "", "在生态保护红线内草原区规划煤炭开发项目"⟩
theorem rule_907ec407a9dd_9 (e : Evidence) :
    review check_907ec407a9dd_9 e = .conflict ↔ conflictFacts check_907ec407a9dd_9 e :=
  conflict_iff check_907ec407a9dd_9 e
example : tests check_907ec407a9dd_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第十一条（节选）　严禁煤矿建设项目未批准先建设。
直接禁止行为
-/
def check_907ec407a9dd_11 : Rule := ⟨.direct, "", "", "煤矿建设项目未批准先建设"⟩
theorem rule_907ec407a9dd_11 (e : Evidence) :
    review check_907ec407a9dd_11 e = .conflict ↔ conflictFacts check_907ec407a9dd_11 e :=
  conflict_iff check_907ec407a9dd_11 e
example : tests check_907ec407a9dd_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区煤炭管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f4b380f0c71
原文节选
第三十条（节选）　禁止进口、销售和燃用不符合质量标准的煤炭。
直接禁止行为
-/
def check_907ec407a9dd_30 : Rule := ⟨.direct, "", "", "进口、销售和燃用不符合质量标准的煤炭"⟩
theorem rule_907ec407a9dd_30 (e : Evidence) :
    review check_907ec407a9dd_30 e = .conflict ↔ conflictFacts check_907ec407a9dd_30 e :=
  conflict_iff check_907ec407a9dd_30 e
example : tests check_907ec407a9dd_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181806a84f101806fc9765744a6
原文节选
第十三条（节选）　任何单位和个人无正当理由不得阻挠经依法批准的燃气工程项目的施工。
直接禁止行为
-/
def check_ef5ac17367ca_13 : Rule := ⟨.direct, "任何单位和个人无正当理由", "", "阻挠经依法批准的燃气工程项目的施工"⟩
theorem rule_ef5ac17367ca_13 (e : Evidence) :
    review check_ef5ac17367ca_13 e = .conflict ↔ conflictFacts check_ef5ac17367ca_13 e :=
  conflict_iff check_ef5ac17367ca_13 e
example : tests check_ef5ac17367ca_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第十三条（节选）　物业使用人在物业服务活动中的权利、义务由业主和物业使用人约定，但不得违反法律、法规和管理规约的有关规定。
直接禁止行为
-/
def check_3a4804a65aff_13 : Rule := ⟨.direct, "物业使用人在物业服务活动中的权利、义务由业主和物业使用人约定，但", "", "违反法律、法规和管理规约的有关规定"⟩
theorem rule_3a4804a65aff_13 (e : Evidence) :
    review check_3a4804a65aff_13 e = .conflict ↔ conflictFacts check_3a4804a65aff_13 e :=
  conflict_iff check_3a4804a65aff_13 e
example : tests check_3a4804a65aff_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第三十一条（节选）　业主委员会委员本人、配偶及其直系亲属不得在本物业管理区域内的物业服务人中兼职或者与该物业服务人有其他利害关系。
直接禁止行为
-/
def check_3a4804a65aff_31 : Rule := ⟨.direct, "业主委员会委员本人、配偶及其直系亲属", "", "在本物业管理区域内的物业服务人中兼职或者与该物业服务人有其他利害关系"⟩
theorem rule_3a4804a65aff_31 (e : Evidence) :
    review check_3a4804a65aff_31 e = .conflict ↔ conflictFacts check_3a4804a65aff_31 e :=
  conflict_iff check_3a4804a65aff_31 e
example : tests check_3a4804a65aff_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff0af8b9a38be
原文节选
第五十四条（节选）　不得采取停止供水、供电、供热、供气以及限制业主进入小区、入户等方式催交或者变相催交物业服务费；
直接禁止行为
-/
def check_3a4804a65aff_54 : Rule := ⟨.direct, "", "", "采取停止供水、供电、供热、供气以及限制业主进入小区、入户等方式催交或者变相催交物业服务费"⟩
theorem rule_3a4804a65aff_54 (e : Evidence) :
    review check_3a4804a65aff_54 e = .conflict ↔ conflictFacts check_3a4804a65aff_54 e :=
  conflict_iff check_3a4804a65aff_54 e
example : tests check_3a4804a65aff_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b7e242c1db7
原文节选
第十二条（节选）　高耗能特种设备的安装、改造、修理不得降低产品及其系统的原有能效指标。
直接禁止行为
-/
def check_9e1afc177b30_12 : Rule := ⟨.direct, "高耗能特种设备的安装、改造、修理", "", "降低产品及其系统的原有能效指标"⟩
theorem rule_9e1afc177b30_12 (e : Evidence) :
    review check_9e1afc177b30_12 e = .conflict ↔ conflictFacts check_9e1afc177b30_12 e :=
  conflict_iff check_9e1afc177b30_12 e
example : tests check_9e1afc177b30_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十四条（节选）　新建架空电力线路不得跨越储存易燃、易爆物品仓库的区域；
直接禁止行为
-/
def check_cf1ce8b61574_24 : Rule := ⟨.direct, "新建架空电力线路", "", "跨越储存易燃、易爆物品仓库的区域"⟩
theorem rule_cf1ce8b61574_24 (e : Evidence) :
    review check_cf1ce8b61574_24 e = .conflict ↔ conflictFacts check_cf1ce8b61574_24 e :=
  conflict_iff check_cf1ce8b61574_24 e
example : tests check_cf1ce8b61574_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第八条（节选）　禁止销售未获得强制性产品认证的电动自行车。
直接禁止行为
-/
def check_9139632c2e46_8 : Rule := ⟨.direct, "", "", "销售未获得强制性产品认证的电动自行车"⟩
theorem rule_9139632c2e46_8 (e : Evidence) :
    review check_9139632c2e46_8 e = .conflict ↔ conflictFacts check_9139632c2e46_8 e :=
  conflict_iff check_9139632c2e46_8 e
example : tests check_9139632c2e46_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第二十条（节选）　过渡期通行号牌有效期为五年，有效期满后该电动自行车不得上道路行驶。
直接禁止行为
-/
def check_9139632c2e46_20 : Rule := ⟨.direct, "过渡期通行号牌有效期为五年，有效期满后该电动自行车", "", "上道路行驶"⟩
theorem rule_9139632c2e46_20 (e : Evidence) :
    review check_9139632c2e46_20 e = .conflict ↔ conflictFacts check_9139632c2e46_20 e :=
  conflict_iff check_9139632c2e46_20 e
example : tests check_9139632c2e46_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cbbbb023da2
原文节选
第三十三条（节选）　禁止携带电动自行车以及电池进入电梯轿厢。
直接禁止行为
-/
def check_9139632c2e46_33 : Rule := ⟨.direct, "", "", "携带电动自行车以及电池进入电梯轿厢"⟩
theorem rule_9139632c2e46_33 (e : Evidence) :
    review check_9139632c2e46_33 e = .conflict ↔ conflictFacts check_9139632c2e46_33 e :=
  conflict_iff check_9139632c2e46_33 e
example : tests check_9139632c2e46_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第二十四条（节选）　禁止畜禽定点屠宰厂（场）以及其他任何单位和个人对畜禽、畜禽产品注水或者注入其他物质。
直接禁止行为
-/
def check_d307f81e550e_24 : Rule := ⟨.direct, "", "", "畜禽定点屠宰厂（场）以及其他任何单位和个人对畜禽、畜禽产品注水或者注入其他物质"⟩
theorem rule_d307f81e550e_24 (e : Evidence) :
    review check_d307f81e550e_24 e = .conflict ↔ conflictFacts check_d307f81e550e_24 e :=
  conflict_iff check_d307f81e550e_24 e
example : tests check_d307f81e550e_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
原文节选
第四十六条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事畜禽屠宰管理活动。
直接禁止行为
-/
def check_d307f81e550e_46 : Rule := ⟨.direct, "因食品安全犯罪被判处有期徒刑以上刑罚的，终身", "", "从事畜禽屠宰管理活动"⟩
theorem rule_d307f81e550e_46 (e : Evidence) :
    review check_d307f81e550e_46 e = .conflict ↔ conflictFacts check_d307f81e550e_46 e :=
  conflict_iff check_d307f81e550e_46 e
example : tests check_d307f81e550e_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第五十六条（节选）　人民调解、行政调解、行政裁决、行政复议、劳动争议和农村土地承包经营纠纷调解与仲裁，不得收取当事人费用。
直接禁止行为
-/
def check_e2f459ca545e_56 : Rule := ⟨.direct, "人民调解、行政调解、行政裁决、行政复议、劳动争议和农村土地承包经营纠纷调解与仲裁，", "", "收取当事人费用"⟩
theorem rule_e2f459ca545e_56 (e : Evidence) :
    review check_e2f459ca545e_56 e = .conflict ↔ conflictFacts check_e2f459ca545e_56 e :=
  conflict_iff check_e2f459ca545e_56 e
example : tests check_e2f459ca545e_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第七十三条（节选）　禁止危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术研究开发和应用活动。
直接禁止行为
-/
def check_455e1f8db19a_73 : Rule := ⟨.direct, "", "", "危害国家安全、损害社会公共利益、危害人体健康、违背科研诚信和科技伦理的科学技术研究开发和应用活动"⟩
theorem rule_455e1f8db19a_73 (e : Evidence) :
    review check_455e1f8db19a_73 e = .conflict ↔ conflictFacts check_455e1f8db19a_73 e :=
  conflict_iff check_455e1f8db19a_73 e
example : tests check_455e1f8db19a_73 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
原文节选
第七条（节选）　任何组织或者个人不得歧视、侮辱精神障碍患者及其家庭成员；
直接禁止行为
-/
def check_b498fa8ea938_7 : Rule := ⟨.direct, "任何组织或者个人", "", "歧视、侮辱精神障碍患者及其家庭成员"⟩
theorem rule_b498fa8ea938_7 (e : Evidence) :
    review check_b498fa8ea938_7 e = .conflict ↔ conflictFacts check_b498fa8ea938_7 e :=
  conflict_iff check_b498fa8ea938_7 e
example : tests check_b498fa8ea938_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
原文节选
第十五条（节选）　各级人民政府统计机构及各主管部门组织的统计调查，不得与上级人民政府统计机关和上一级主管部门的统计调查重复、矛盾。
直接禁止行为
-/
def check_1ff5b670963e_15 : Rule := ⟨.direct, "各级人民政府统计机构及各主管部门组织的统计调查，", "", "与上级人民政府统计机关和上一级主管部门的统计调查重复、矛盾"⟩
theorem rule_1ff5b670963e_15 (e : Evidence) :
    review check_1ff5b670963e_15 e = .conflict ↔ conflictFacts check_1ff5b670963e_15 e :=
  conflict_iff check_1ff5b670963e_15 e
example : tests check_1ff5b670963e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c210322f29
原文节选
第二十八条（节选）　禁止将地下水、自来水作为景观河、人工湖用水。
直接禁止行为
-/
def check_ca4ab8dafed7_28 : Rule := ⟨.direct, "", "", "将地下水、自来水作为景观河、人工湖用水"⟩
theorem rule_ca4ab8dafed7_28 (e : Evidence) :
    review check_ca4ab8dafed7_28 e = .conflict ↔ conflictFacts check_ca4ab8dafed7_28 e :=
  conflict_iff check_ca4ab8dafed7_28 e
example : tests check_ca4ab8dafed7_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第十一条（节选）　在草原承包经营期内，不得对承包经营者使用的草原进行调整；
直接禁止行为
-/
def check_0a9b6a3c3d84_11 : Rule := ⟨.direct, "在草原承包经营期内，", "", "对承包经营者使用的草原进行调整"⟩
theorem rule_0a9b6a3c3d84_11 (e : Evidence) :
    review check_0a9b6a3c3d84_11 e = .conflict ↔ conflictFacts check_0a9b6a3c3d84_11 e :=
  conflict_iff check_0a9b6a3c3d84_11 e
example : tests check_0a9b6a3c3d84_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十二条（节选）　利用天然草原建设人工草地、饲草饲料基地和草种繁育基地，不得改变草原地类性质。
直接禁止行为
-/
def check_0a9b6a3c3d84_22 : Rule := ⟨.direct, "利用天然草原建设人工草地、饲草饲料基地和草种繁育基地，", "", "改变草原地类性质"⟩
theorem rule_0a9b6a3c3d84_22 (e : Evidence) :
    review check_0a9b6a3c3d84_22 e = .conflict ↔ conflictFacts check_0a9b6a3c3d84_22 e :=
  conflict_iff check_0a9b6a3c3d84_22 e
example : tests check_0a9b6a3c3d84_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第二十九条（节选）　禁止以挖草皮、挖草炭等方式破坏草原植被。
直接禁止行为
-/
def check_0a9b6a3c3d84_29 : Rule := ⟨.direct, "", "", "以挖草皮、挖草炭等方式破坏草原植被"⟩
theorem rule_0a9b6a3c3d84_29 (e : Evidence) :
    review check_0a9b6a3c3d84_29 e = .conflict ↔ conflictFacts check_0a9b6a3c3d84_29 e :=
  conflict_iff check_0a9b6a3c3d84_29 e
example : tests check_0a9b6a3c3d84_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十二条（节选）　禁止在草原上非法采集发菜、苁蓉、甘草、麻黄、防风、柴胡等野生植物或者破坏其生长环境。
直接禁止行为
-/
def check_0a9b6a3c3d84_32 : Rule := ⟨.direct, "", "", "在草原上非法采集发菜、苁蓉、甘草、麻黄、防风、柴胡等野生植物或者破坏其生长环境"⟩
theorem rule_0a9b6a3c3d84_32 (e : Evidence) :
    review check_0a9b6a3c3d84_32 e = .conflict ↔ conflictFacts check_0a9b6a3c3d84_32 e :=
  conflict_iff check_0a9b6a3c3d84_32 e
example : tests check_0a9b6a3c3d84_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第三十四条（节选）　禁止向草原倾倒生活垃圾、工程废料、残土等废弃物。
直接禁止行为
-/
def check_0a9b6a3c3d84_34 : Rule := ⟨.direct, "", "", "向草原倾倒生活垃圾、工程废料、残土等废弃物"⟩
theorem rule_0a9b6a3c3d84_34 (e : Evidence) :
    review check_0a9b6a3c3d84_34 e = .conflict ↔ conflictFacts check_0a9b6a3c3d84_34 e :=
  conflict_iff check_0a9b6a3c3d84_34 e
example : tests check_0a9b6a3c3d84_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区草原保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
原文节选
第五十七条（节选）　草原行政主管部门不得委托其他组织或者个人实施行政处罚。
直接禁止行为
-/
def check_0a9b6a3c3d84_57 : Rule := ⟨.direct, "草原行政主管部门", "", "委托其他组织或者个人实施行政处罚"⟩
theorem rule_0a9b6a3c3d84_57 (e : Evidence) :
    review check_0a9b6a3c3d84_57 e = .conflict ↔ conflictFacts check_0a9b6a3c3d84_57 e :=
  conflict_iff check_0a9b6a3c3d84_57 e
example : tests check_0a9b6a3c3d84_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二十五条（节选）　有关单位或者当事人不得拒绝、阻碍市场监督管理行政执法人员依法进行的监督检查。
直接禁止行为
-/
def check_67c8054eef66_25 : Rule := ⟨.direct, "有关单位或者当事人", "", "拒绝、阻碍市场监督管理行政执法人员依法进行的监督检查"⟩
theorem rule_67c8054eef66_25 (e : Evidence) :
    review check_67c8054eef66_25 e = .conflict ↔ conflictFacts check_67c8054eef66_25 e :=
  conflict_iff check_67c8054eef66_25 e
example : tests check_67c8054eef66_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第十九条（节选）　任何组织和个人不得非法出入跨境经济合作区；
直接禁止行为
-/
def check_bb974b80623e_19 : Rule := ⟨.direct, "任何组织和个人", "", "非法出入跨境经济合作区"⟩
theorem rule_bb974b80623e_19 (e : Evidence) :
    review check_bb974b80623e_19 e = .conflict ↔ conflictFacts check_bb974b80623e_19 e :=
  conflict_iff check_bb974b80623e_19 e
example : tests check_bb974b80623e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十三条（节选）　任何组织和个人未经自治区人民政府批准，不得移动、拆除、损毁边境管理区内用于国土保护、森林草原防火、生态环境保护、测量测绘等设施和标志物。
须事先取得批准
-/
def check_bb974b80623e_23 : Rule := ⟨.prior .approval, "任何组织和个人未经自治区人民政府批准，", "未经自治区人民政府批准", "移动、拆除、损毁边境管理区内用于国土保护、森林草原防火、生态环境保护、测量测绘等设施和标志物"⟩
theorem rule_bb974b80623e_23 (e : Evidence) :
    review check_bb974b80623e_23 e = .conflict ↔ conflictFacts check_bb974b80623e_23 e :=
  conflict_iff check_bb974b80623e_23 e
example : tests check_bb974b80623e_23 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二十五条（节选）　任何组织和个人未经依法批准不得在陆地国界我侧五公里范围内从事采矿、伐木、采石、挖沙、淘金等生产作业。
须事先取得批准
-/
def check_bb974b80623e_25 : Rule := ⟨.prior .approval, "任何组织和个人未经依法批准", "未经依法批准", "在陆地国界我侧五公里范围内从事采矿、伐木、采石、挖沙、淘金等生产作业"⟩
theorem rule_bb974b80623e_25 (e : Evidence) :
    review check_bb974b80623e_25 e = .conflict ↔ conflictFacts check_bb974b80623e_25 e :=
  conflict_iff check_bb974b80623e_25 e
example : tests check_bb974b80623e_25 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第七条（节选）　禁止货车、拖拉机、三轮汽车、低速货车、客货两用车、摩托车、二轮和三轮电瓶车等车辆从事客运经营。
直接禁止行为
-/
def check_71cb0ec0684f_7 : Rule := ⟨.direct, "", "", "货车、拖拉机、三轮汽车、低速货车、客货两用车、摩托车、二轮和三轮电瓶车等车辆从事客运经营"⟩
theorem rule_71cb0ec0684f_7 (e : Evidence) :
    review check_71cb0ec0684f_7 e = .conflict ↔ conflictFacts check_71cb0ec0684f_7 e :=
  conflict_iff check_71cb0ec0684f_7 e
example : tests check_71cb0ec0684f_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
原文节选
第九条（节选）　道路运输经营者不得转让、出租道路运输经营许可证、道路运输证、从业资格证、国际道路运输行车许可证、客运班车线路标志牌等。
直接禁止行为
-/
def check_71cb0ec0684f_9 : Rule := ⟨.direct, "道路运输经营者", "", "转让、出租道路运输经营许可证、道路运输证、从业资格证、国际道路运输行车许可证、客运班车线路标志牌等"⟩
theorem rule_71cb0ec0684f_9 (e : Evidence) :
    review check_71cb0ec0684f_9 e = .conflict ↔ conflictFacts check_71cb0ec0684f_9 e :=
  conflict_iff check_71cb0ec0684f_9 e
example : tests check_71cb0ec0684f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第三十六条（节选）　快递企业及其从业人员不得冒领、私自开拆、隐匿、毁弃或者非法检查快件；
直接禁止行为
-/
def check_af706742a885_36 : Rule := ⟨.direct, "快递企业及其从业人员", "", "冒领、私自开拆、隐匿、毁弃或者非法检查快件"⟩
theorem rule_af706742a885_36 (e : Evidence) :
    review check_af706742a885_36 e = .conflict ↔ conflictFacts check_af706742a885_36 e :=
  conflict_iff check_af706742a885_36 e
example : tests check_af706742a885_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b359e648a3579
原文节选
第二十五条（节选）　禁止在沙化土地上砍挖灌木、药材及其他固沙植物。
直接禁止行为
-/
def check_25760ed43daa_25 : Rule := ⟨.direct, "", "", "在沙化土地上砍挖灌木、药材及其他固沙植物"⟩
theorem rule_25760ed43daa_25 (e : Evidence) :
    review check_25760ed43daa_25 e = .conflict ↔ conflictFacts check_25760ed43daa_25 e :=
  conflict_iff check_25760ed43daa_25 e
example : tests check_25760ed43daa_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第十七条（节选）　不得以欺骗、贿赂等不正当手段取得登记证。
直接禁止行为
-/
def check_0c1b0e5c5225_17 : Rule := ⟨.direct, "", "", "以欺骗、贿赂等不正当手段取得登记证"⟩
theorem rule_0c1b0e5c5225_17 (e : Evidence) :
    review check_0c1b0e5c5225_17 e = .conflict ↔ conflictFacts check_0c1b0e5c5225_17 e :=
  conflict_iff check_0c1b0e5c5225_17 e
example : tests check_0c1b0e5c5225_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第三十条（节选）　幼儿园、中小学校门口周围100米范围内，不得划定为食品摊贩经营区域。
直接禁止行为
-/
def check_0c1b0e5c5225_30 : Rule := ⟨.direct, "幼儿园、中小学校门口周围100米范围内，", "", "划定为食品摊贩经营区域"⟩
theorem rule_0c1b0e5c5225_30 (e : Evidence) :
    review check_0c1b0e5c5225_30 e = .conflict ↔ conflictFacts check_0c1b0e5c5225_30 e :=
  conflict_iff check_0c1b0e5c5225_30 e
example : tests check_0c1b0e5c5225_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
