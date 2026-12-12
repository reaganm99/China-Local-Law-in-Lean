import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十七条（节选）　主办单位答复代表时，应当向代表说明相关协办单位的处理意见。
阶段义务
-/
def check_e9a340d2d2fb_17 : Clause := .duty "主办单位答复代表时" "" "向代表说明相关协办单位的处理意见"
theorem rule_e9a340d2d2fb_17 (f : Key → Fact) :
    evaluate check_e9a340d2d2fb_17 f = .opposed ↔ Opposed check_e9a340d2d2fb_17 f :=
  opposed_iff _ _
example : probes check_e9a340d2d2fb_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十六条（节选）　省人民代表大会常务委员会审议实施情况报告时，应当邀请提案人列席会议。
阶段义务
-/
def check_a0b54798f6c9_16 : Clause := .duty "省人民代表大会常务委员会审议实施情况报告时" "" "邀请提案人列席会议"
theorem rule_a0b54798f6c9_16 (f : Key → Fact) :
    evaluate check_a0b54798f6c9_16 f = .opposed ↔ Opposed check_a0b54798f6c9_16 f :=
  opposed_iff _ _
example : probes check_a0b54798f6c9_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的省人民代表大会代表列席会议。
阶段义务
-/
def check_98337048664b_32 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的省人民代表大会代表列席会议"
theorem rule_98337048664b_32 (f : Key → Fact) :
    evaluate check_98337048664b_32 f = .opposed ↔ Opposed check_98337048664b_32 f :=
  opposed_iff _ _
example : probes check_98337048664b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第三十八条（节选）　专门委员会之间对地方性法规草案的重要问题意见不一致时，应当向主任会议报告。
阶段义务
-/
def check_98337048664b_38 : Clause := .duty "专门委员会之间对地方性法规草案的重要问题意见不一致时" "" "向主任会议报告"
theorem rule_98337048664b_38 (f : Key → Fact) :
    evaluate check_98337048664b_38 f = .opposed ↔ Opposed check_98337048664b_38 f :=
  opposed_iff _ _
example : probes check_98337048664b_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第四十九条（节选）　立法计划通过后，应当送省人民代表大会常务委员会法制工作机构。
阶段义务
-/
def check_98337048664b_49 : Clause := .duty "立法计划通过后" "" "送省人民代表大会常务委员会法制工作机构"
theorem rule_98337048664b_49 (f : Key → Fact) :
    evaluate check_98337048664b_49 f = .opposed ↔ Opposed check_98337048664b_49 f :=
  opposed_iff _ _
example : probes check_98337048664b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
原文节选
第七条（节选）　常委会会议举行前，常委会组成人员应当就会议议题做好审议准备。
阶段义务
-/
def check_bcef060551eb_7 : Clause := .duty "常委会会议举行前" "常委会组成人员" "就会议议题做好审议准备"
theorem rule_bcef060551eb_7 (f : Key → Fact) :
    evaluate check_bcef060551eb_7 f = .opposed ↔ Opposed check_bcef060551eb_7 f :=
  opposed_iff _ _
example : probes check_bcef060551eb_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十八条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_43e1d2b81e64_38 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_43e1d2b81e64_38 (f : Key → Fact) :
    evaluate check_43e1d2b81e64_38 f = .opposed ↔ Opposed check_43e1d2b81e64_38 f :=
  opposed_iff _ _
example : probes check_43e1d2b81e64_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第四十一条（节选）　未经批准，不得调整预算。
批准或同意等前提
-/
def check_43e1d2b81e64_41 : Clause := .ban "未经批准" "" "调整预算"
theorem rule_43e1d2b81e64_41 (f : Key → Fact) :
    evaluate check_43e1d2b81e64_41 f = .opposed ↔ Opposed check_43e1d2b81e64_41 f :=
  opposed_iff _ _
example : probes check_43e1d2b81e64_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第十九条（节选）　国有独资企业、国有独资公司、国有资本控股公司讨论、决定经营管理重大事项前，应当听取法律顾问的法律意见。
阶段义务
-/
def check_67cfe99e8bb9_19 : Clause := .duty "国有独资企业、国有独资公司、国有资本控股公司讨论、决定经营管理重大事项前" "" "听取法律顾问的法律意见"
theorem rule_67cfe99e8bb9_19 (f : Key → Fact) :
    evaluate check_67cfe99e8bb9_19 f = .opposed ↔ Opposed check_67cfe99e8bb9_19 f :=
  opposed_iff _ _
example : probes check_67cfe99e8bb9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十四条（节选）　协商代表产生后，应当向全体职工公告。
阶段义务
-/
def check_872e9c994410_14 : Clause := .duty "协商代表产生后" "" "向全体职工公告"
theorem rule_872e9c994410_14 (f : Key → Fact) :
    evaluate check_872e9c994410_14 f = .opposed ↔ Opposed check_872e9c994410_14 f :=
  opposed_iff _ _
example : probes check_872e9c994410_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第十九条（节选）　在协商期间，企业和职工双方协商代表不得采取威胁、收买、欺骗等不正当手段或者过激、歧视性行为干扰工资集体协商。
阶段禁止
-/
def check_872e9c994410_19 : Clause := .ban "在协商期间" "企业和职工双方协商代表" "采取威胁、收买、欺骗等不正当手段或者过激、歧视性行为干扰工资集体协商"
theorem rule_872e9c994410_19 (f : Key → Fact) :
    evaluate check_872e9c994410_19 f = .opposed ↔ Opposed check_872e9c994410_19 f :=
  opposed_iff _ _
example : probes check_872e9c994410_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
原文节选
第二十九条（节选）　企业和企业经营者因涉企经济纠纷受到威胁、恐吓、人身攻击、人身伤害、非法限制人身自由等违法行为侵害时，有关部门应当依法及时查处。
阶段义务
-/
def check_53e4e1419acc_29 : Clause := .duty "企业和企业经营者因涉企经济纠纷受到威胁、恐吓、人身攻击、人身伤害、非法限制人身自由等违法行为侵害时" "有关部门" "依法及时查处"
theorem rule_53e4e1419acc_29 (f : Key → Fact) :
    evaluate check_53e4e1419acc_29 f = .opposed ↔ Opposed check_53e4e1419acc_29 f :=
  opposed_iff _ _
example : probes check_53e4e1419acc_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第四十三条（节选）　市场主体合法权益受到损害时，司法行政等有关部门、单位应当依法提供法律维权服务。
阶段义务
-/
def check_40647c718fb4_43 : Clause := .duty "市场主体合法权益受到损害时" "司法行政等有关部门、单位" "依法提供法律维权服务"
theorem rule_40647c718fb4_43 (f : Key → Fact) :
    evaluate check_40647c718fb4_43 f = .opposed ↔ Opposed check_40647c718fb4_43 f :=
  opposed_iff _ _
example : probes check_40647c718fb4_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第五十条（节选）　省、市、县人民政府及其有关部门在招商引资过程中，不得作出违背现行法律、法规、规章以及不能落实或者超出本级人民政府职权职能范围的政策承诺。
阶段禁止
-/
def check_40647c718fb4_50 : Clause := .ban "省、市、县人民政府及其有关部门在招商引资过程中" "" "作出违背现行法律、法规、规章以及不能落实或者超出本级人民政府职权职能范围的政策承诺"
theorem rule_40647c718fb4_50 (f : Key → Fact) :
    evaluate check_40647c718fb4_50 f = .opposed ↔ Opposed check_40647c718fb4_50 f :=
  opposed_iff _ _
example : probes check_40647c718fb4_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第七条（节选）　单位负责人或者其授权的人员在处理报销凭证、资产核销、对外投资等经济业务事项时，应当签署明确的意见。
阶段义务
-/
def check_b2252afcbf85_7 : Clause := .duty "单位负责人或者其授权的人员在处理报销凭证、资产核销、对外投资等经济业务事项时" "" "签署明确的意见"
theorem rule_b2252afcbf85_7 (f : Key → Fact) :
    evaluate check_b2252afcbf85_7 f = .opposed ↔ Opposed check_b2252afcbf85_7 f :=
  opposed_iff _ _
example : probes check_b2252afcbf85_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二十五条（节选）　单位处理重大对外投资、资产处置、资金调度和其他重要经济业务事项时，应当征求总会计师、会计机构负责人的意见。
阶段义务
-/
def check_b2252afcbf85_25 : Clause := .duty "单位处理重大对外投资、资产处置、资金调度和其他重要经济业务事项时" "" "征求总会计师、会计机构负责人的意见"
theorem rule_b2252afcbf85_25 (f : Key → Fact) :
    evaluate check_b2252afcbf85_25 f = .opposed ↔ Opposed check_b2252afcbf85_25 f :=
  opposed_iff _ _
example : probes check_b2252afcbf85_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二十七条（节选）　单位在办理票据领购时，财政部门应当查验会计机构负责人、会计人员的会计从业资格证书或者代理记账许可证书、委托代理记账合同。
阶段义务
-/
def check_b2252afcbf85_27 : Clause := .duty "单位在办理票据领购时" "财政部门" "查验会计机构负责人、会计人员的会计从业资格证书或者代理记账许可证书、委托代理记账合同"
theorem rule_b2252afcbf85_27 (f : Key → Fact) :
    evaluate check_b2252afcbf85_27 f = .opposed ↔ Opposed check_b2252afcbf85_27 f :=
  opposed_iff _ _
example : probes check_b2252afcbf85_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第十八条（节选）　省、市公安机关收到备案材料后，应当及时将备案单位名录向社会公布。
阶段义务
-/
def check_e126017d3aba_18 : Clause := .duty "省、市公安机关收到备案材料后" "" "及时将备案单位名录向社会公布"
theorem rule_e126017d3aba_18 (f : Key → Fact) :
    evaluate check_e126017d3aba_18 f = .opposed ↔ Opposed check_e126017d3aba_18 f :=
  opposed_iff _ _
example : probes check_e126017d3aba_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
原文节选
第二十七条（节选）　公安机关实施监督检查时，有关单位和个人应当予以配合。
阶段义务
-/
def check_e126017d3aba_27 : Clause := .duty "公安机关实施监督检查时" "有关单位和个人" "予以配合"
theorem rule_e126017d3aba_27 (f : Key → Fact) :
    evaluate check_e126017d3aba_27 f = .opposed ↔ Opposed check_e126017d3aba_27 f :=
  opposed_iff _ _
example : probes check_e126017d3aba_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第四十六条（节选）　责任人在履行处理决定前，应当将其车辆停放在公路管理机构指定的地点。
阶段义务
-/
def check_fd7c93069473_46 : Clause := .duty "责任人在履行处理决定前" "" "将其车辆停放在公路管理机构指定的地点"
theorem rule_fd7c93069473_46 (f : Key → Fact) :
    evaluate check_fd7c93069473_46 f = .opposed ↔ Opposed check_fd7c93069473_46 f :=
  opposed_iff _ _
example : probes check_fd7c93069473_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十二条（节选）　县人民政府征集工作机构审定新兵时，应当坚持集体讨论、公开、择优的原则。
阶段义务
-/
def check_766e483c27e4_12 : Clause := .duty "县人民政府征集工作机构审定新兵时" "" "坚持集体讨论、公开、择优的原则"
theorem rule_766e483c27e4_12 (f : Key → Fact) :
    evaluate check_766e483c27e4_12 f = .opposed ↔ Opposed check_766e483c27e4_12 f :=
  opposed_iff _ _
example : probes check_766e483c27e4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第七十七条（节选）　接到投诉举报后，应当及时核实、处理。
阶段义务
-/
def check_a83ad8cdf931_77 : Clause := .duty "接到投诉举报后" "" "及时核实、处理"
theorem rule_a83ad8cdf931_77 (f : Key → Fact) :
    evaluate check_a83ad8cdf931_77 f = .opposed ↔ Opposed check_a83ad8cdf931_77 f :=
  opposed_iff _ _
example : probes check_a83ad8cdf931_77 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十条（节选）　兽医依法从事动物防疫、防疫监督活动时，任何单位或者个人不得妨碍、拒绝。
阶段禁止
-/
def check_dd716b4fb974_20 : Clause := .ban "兽医依法从事动物防疫、防疫监督活动时" "任何单位或者个人" "妨碍、拒绝"
theorem rule_dd716b4fb974_20 (f : Key → Fact) :
    evaluate check_dd716b4fb974_20 f = .opposed ↔ Opposed check_dd716b4fb974_20 f :=
  opposed_iff _ _
example : probes check_dd716b4fb974_20 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第二十八条（节选）　兽医监督员实施监督检查时，必须出示兽医监督员证。
阶段义务
-/
def check_dd716b4fb974_28 : Clause := .duty "兽医监督员实施监督检查时" "" "出示兽医监督员证"
theorem rule_dd716b4fb974_28 (f : Key → Fact) :
    evaluate check_dd716b4fb974_28 f = .opposed ↔ Opposed check_dd716b4fb974_28 f :=
  opposed_iff _ _
example : probes check_dd716b4fb974_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第十四条（节选）　主要农作物品种在推广前，应当通过国家级或者省级审定。
阶段义务
-/
def check_84f422e01734_14 : Clause := .duty "主要农作物品种在推广前" "" "通过国家级或者省级审定"
theorem rule_84f422e01734_14 (f : Key → Fact) :
    evaluate check_84f422e01734_14 f = .opposed ↔ Opposed check_84f422e01734_14 f :=
  opposed_iff _ _
example : probes check_84f422e01734_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第三十条（节选）　人民法院作出人身安全保护令后，应当送达申请人、被申请人、公安机关以及居民委员会、村民委员会等有关组织。
阶段义务
-/
def check_d7cc887e46a1_30 : Clause := .duty "人民法院作出人身安全保护令后" "" "送达申请人、被申请人、公安机关以及居民委员会、村民委员会等有关组织"
theorem rule_d7cc887e46a1_30 (f : Key → Fact) :
    evaluate check_d7cc887e46a1_30 f = .opposed ↔ Opposed check_d7cc887e46a1_30 f :=
  opposed_iff _ _
example : probes check_d7cc887e46a1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第十二条（节选）　国有化石收藏单位的法定代表人变更时，应当办理馆藏化石移交手续。
阶段义务
-/
def check_936531c486b1_12 : Clause := .duty "国有化石收藏单位的法定代表人变更时" "" "办理馆藏化石移交手续"
theorem rule_936531c486b1_12 (f : Key → Fact) :
    evaluate check_936531c486b1_12 f = .opposed ↔ Opposed check_936531c486b1_12 f :=
  opposed_iff _ _
example : probes check_936531c486b1_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十八条（节选）　专门委员会、常务委员会工作机构和法制工作机构审查工作结束后，应当按照档案管理规定将审查有关材料送常务委员会办公厅（室）存档。
阶段义务
-/
def check_21c4442da8a2_28 : Clause := .duty "专门委员会、常务委员会工作机构和法制工作机构审查工作结束后" "" "按照档案管理规定将审查有关材料送常务委员会办公厅（室）存档"
theorem rule_21c4442da8a2_28 (f : Key → Fact) :
    evaluate check_21c4442da8a2_28 f = .opposed ↔ Opposed check_21c4442da8a2_28 f :=
  opposed_iff _ _
example : probes check_21c4442da8a2_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b299e541d1f44
原文节选
第三条（节选）　未经批准，任何单位和个人不得擅自动用地方储备粮。
批准或同意等前提
-/
def check_65ef02f4cd23_3 : Clause := .ban "未经批准" "任何单位和个人" "擅自动用地方储备粮"
theorem rule_65ef02f4cd23_3 (f : Key → Fact) :
    evaluate check_65ef02f4cd23_3 f = .opposed ↔ Opposed check_65ef02f4cd23_3 f :=
  opposed_iff _ _
example : probes check_65ef02f4cd23_3 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第十三条（节选）　供热工程验收合格后，建设单位应当向供热行政主管部门和供热单位移交供热设施资料。
阶段义务
-/
def check_0020b69fd860_13 : Clause := .duty "供热工程验收合格后" "建设单位" "向供热行政主管部门和供热单位移交供热设施资料"
theorem rule_0020b69fd860_13 (f : Key → Fact) :
    evaluate check_0020b69fd860_13 f = .opposed ↔ Opposed check_0020b69fd860_13 f :=
  opposed_iff _ _
example : probes check_0020b69fd860_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第二十条（节选）　在作出定价决定后，应当通过政府网站、新闻媒体向社会公布定价决定和对听证会参加人主要意见采纳情况及理由。
阶段义务
-/
def check_0020b69fd860_20 : Clause := .duty "在作出定价决定后" "" "通过政府网站、新闻媒体向社会公布定价决定和对听证会参加人主要意见采纳情况及理由"
theorem rule_0020b69fd860_20 (f : Key → Fact) :
    evaluate check_0020b69fd860_20 f = .opposed ↔ Opposed check_0020b69fd860_20 f :=
  opposed_iff _ _
example : probes check_0020b69fd860_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第二十二条（节选）　燃气管理部门根据市、县人民政府的授权与管道燃气经营者签订特许经营协议后，应当将经营主体、区域、范围、期限等协议主要内容向社会公开。
阶段义务
-/
def check_94644be9d427_22 : Clause := .duty "燃气管理部门根据市、县人民政府的授权与管道燃气经营者签订特许经营协议后" "" "将经营主体、区域、范围、期限等协议主要内容向社会公开"
theorem rule_94644be9d427_22 (f : Key → Fact) :
    evaluate check_94644be9d427_22 f = .opposed ↔ Opposed check_94644be9d427_22 f :=
  opposed_iff _ _
example : probes check_94644be9d427_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第四十四条（节选）　燃气经营者实施入户安全检查前，应当通过书面或者信息化方式通知燃气用户安全检查的日期。
阶段义务
-/
def check_94644be9d427_44 : Clause := .duty "燃气经营者实施入户安全检查前" "" "通过书面或者信息化方式通知燃气用户安全检查的日期"
theorem rule_94644be9d427_44 (f : Key → Fact) :
    evaluate check_94644be9d427_44 f = .opposed ↔ Opposed check_94644be9d427_44 f :=
  opposed_iff _ _
example : probes check_94644be9d427_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十七条（节选）　设计方案确需改变时，应当经原批准机关审批。
阶段义务
-/
def check_6dc80aa549da_17 : Clause := .duty "设计方案确需改变时" "" "经原批准机关审批"
theorem rule_6dc80aa549da_17 (f : Key → Fact) :
    evaluate check_6dc80aa549da_17 f = .opposed ↔ Opposed check_6dc80aa549da_17 f :=
  opposed_iff _ _
example : probes check_6dc80aa549da_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十条（节选）　评估、修订时，应当征求公众意见并将评估情况和修订后的标准及时向社会公布。
阶段义务
-/
def check_c35d5f74b45e_10 : Clause := .duty "评估、修订时" "" "征求公众意见并将评估情况和修订后的标准及时向社会公布"
theorem rule_c35d5f74b45e_10 (f : Key → Fact) :
    evaluate check_c35d5f74b45e_10 f = .opposed ↔ Opposed check_c35d5f74b45e_10 f :=
  opposed_iff _ _
example : probes check_c35d5f74b45e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十三条（节选）　未经依法登记注册或者取得办学许可，任何单位和个人不得举办幼儿园或者其他从事学前教育的机构。
批准或同意等前提
-/
def check_c9f258317277_13 : Clause := .ban "未经依法登记注册或者取得办学许可" "任何单位和个人" "举办幼儿园或者其他从事学前教育的机构"
theorem rule_c9f258317277_13 (f : Key → Fact) :
    evaluate check_c9f258317277_13 f = .opposed ↔ Opposed check_c9f258317277_13 f :=
  opposed_iff _ _
example : probes check_c9f258317277_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第五十五条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即向本单位负责人报告。
阶段义务
-/
def check_bc112a34703f_55 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即向本单位负责人报告"
theorem rule_bc112a34703f_55 (f : Key → Fact) :
    evaluate check_bc112a34703f_55 f = .opposed ↔ Opposed check_bc112a34703f_55 f :=
  opposed_iff _ _
example : probes check_bc112a34703f_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fffe534141
原文节选
第十条（节选）　建设单位在办理新建民用建筑计划、规划审批手续时，必须接受县以上人民政府人民防空主管部门对防空地下室建设的审查。
阶段义务
-/
def check_20e410d2e192_10 : Clause := .duty "建设单位在办理新建民用建筑计划、规划审批手续时" "" "接受县以上人民政府人民防空主管部门对防空地下室建设的审查"
theorem rule_20e410d2e192_10 (f : Key → Fact) :
    evaluate check_20e410d2e192_10 f = .opposed ↔ Opposed check_20e410d2e192_10 f :=
  opposed_iff _ _
example : probes check_20e410d2e192_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第二十一条（节选）　城市在规划企业、学校、街道和居住区时，应当将体育设施纳入建设规划。
阶段义务
-/
def check_2b8f86fdb8d7_21 : Clause := .duty "城市在规划企业、学校、街道和居住区时" "" "将体育设施纳入建设规划"
theorem rule_2b8f86fdb8d7_21 (f : Key → Fact) :
    evaluate check_2b8f86fdb8d7_21 f = .opposed ↔ Opposed check_2b8f86fdb8d7_21 f :=
  opposed_iff _ _
example : probes check_2b8f86fdb8d7_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第十三条（节选）　组织视察和专题调研前，有关专门委员会或者常务委员会有关工作机构应当制定工作方案。
阶段义务
-/
def check_2f9819b82902_13 : Clause := .duty "组织视察和专题调研前" "有关专门委员会或者常务委员会有关工作机构" "制定工作方案"
theorem rule_2f9819b82902_13 (f : Key → Fact) :
    evaluate check_2f9819b82902_13 f = .opposed ↔ Opposed check_2f9819b82902_13 f :=
  opposed_iff _ _
example : probes check_2f9819b82902_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第三十三条（节选）　常务委员会审议本章规定的有关报告后，有关专门委员会或者常务委员会有关工作机构应当及时整理常务委员会组成人员的审议意见。
阶段义务
-/
def check_2f9819b82902_33 : Clause := .duty "常务委员会审议本章规定的有关报告后" "有关专门委员会或者常务委员会有关工作机构" "及时整理常务委员会组成人员的审议意见"
theorem rule_2f9819b82902_33 (f : Key → Fact) :
    evaluate check_2f9819b82902_33 f = .opposed ↔ Opposed check_2f9819b82902_33 f :=
  opposed_iff _ _
example : probes check_2f9819b82902_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第八条（节选）　牌匾、广告牌以及标语牌的文字缺损时，应当及时修复或者拆除。
阶段义务
-/
def check_0473f72108c5_8 : Clause := .duty "牌匾、广告牌以及标语牌的文字缺损时" "" "及时修复或者拆除"
theorem rule_0473f72108c5_8 (f : Key → Fact) :
    evaluate check_0473f72108c5_8 f = .opposed ↔ Opposed check_0473f72108c5_8 f :=
  opposed_iff _ _
example : probes check_0473f72108c5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第七条（节选）　村庄规划在报送审批前，应当经村民会议或村民代表会议讨论同意。
阶段义务
-/
def check_13dc0411ae5a_7 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或村民代表会议讨论同意"
theorem rule_13dc0411ae5a_7 (f : Key → Fact) :
    evaluate check_13dc0411ae5a_7 f = .opposed ↔ Opposed check_13dc0411ae5a_7 f :=
  opposed_iff _ _
example : probes check_13dc0411ae5a_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十一条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_13dc0411ae5a_21 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_13dc0411ae5a_21 (f : Key → Fact) :
    evaluate check_13dc0411ae5a_21 f = .opposed ↔ Opposed check_13dc0411ae5a_21 f :=
  opposed_iff _ _
example : probes check_13dc0411ae5a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第十条（节选）　用人单位在录用职工或者改组、改制时，不得以任何理由歧视或者排斥女职工。
阶段禁止
-/
def check_41c4ef9adeeb_10 : Clause := .ban "用人单位在录用职工或者改组、改制时" "" "以任何理由歧视或者排斥女职工"
theorem rule_41c4ef9adeeb_10 (f : Key → Fact) :
    evaluate check_41c4ef9adeeb_10 f = .opposed ↔ Opposed check_41c4ef9adeeb_10 f :=
  opposed_iff _ _
example : probes check_41c4ef9adeeb_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
原文节选
第二十一条（节选）　不直接抚养子女的离异妇女探望其未成年子女时，监护人和有关单位应当提供方便。
阶段义务
-/
def check_41c4ef9adeeb_21 : Clause := .duty "不直接抚养子女的离异妇女探望其未成年子女时" "监护人和有关单位" "提供方便"
theorem rule_41c4ef9adeeb_21 (f : Key → Fact) :
    evaluate check_41c4ef9adeeb_21 f = .opposed ↔ Opposed check_41c4ef9adeeb_21 f :=
  opposed_iff _ _
example : probes check_41c4ef9adeeb_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十七条（节选）　企业、事业单位、社会组织在研究制定重要规章制度和涉及职工切身利益的重大问题时，应当事先征求工会意见。
阶段义务
-/
def check_d70e081f13f4_17 : Clause := .duty "企业、事业单位、社会组织在研究制定重要规章制度和涉及职工切身利益的重大问题时" "" "事先征求工会意见"
theorem rule_d70e081f13f4_17 (f : Key → Fact) :
    evaluate check_d70e081f13f4_17 f = .opposed ↔ Opposed check_d70e081f13f4_17 f :=
  opposed_iff _ _
example : probes check_d70e081f13f4_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十九条（节选）　政府有关部门、企业、实行企业化管理的事业单位、社会组织拟订劳动合同文本时，应当听取工会的意见。
阶段义务
-/
def check_d70e081f13f4_19 : Clause := .duty "政府有关部门、企业、实行企业化管理的事业单位、社会组织拟订劳动合同文本时" "" "听取工会的意见"
theorem rule_d70e081f13f4_19 (f : Key → Fact) :
    evaluate check_d70e081f13f4_19 f = .opposed ↔ Opposed check_d70e081f13f4_19 f :=
  opposed_iff _ _
example : probes check_d70e081f13f4_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第二十五条（节选）　省属高等院校和中等专业学校招生时，应当扩大自治县定向招生比例。
阶段义务
-/
def check_4d8ffbd0de34_25 : Clause := .duty "省属高等院校和中等专业学校招生时" "" "扩大自治县定向招生比例"
theorem rule_4d8ffbd0de34_25 (f : Key → Fact) :
    evaluate check_4d8ffbd0de34_25 f = .opposed ↔ Opposed check_4d8ffbd0de34_25 f :=
  opposed_iff _ _
example : probes check_4d8ffbd0de34_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第十条（节选）　各级人民政府在制定城市、工业、农业发展规划时，必须以水资源评价作为重要依据。
阶段义务
-/
def check_4f3523a4c652_10 : Clause := .duty "各级人民政府在制定城市、工业、农业发展规划时" "" "以水资源评价作为重要依据"
theorem rule_4f3523a4c652_10 (f : Key → Fact) :
    evaluate check_4f3523a4c652_10 f = .opposed ↔ Opposed check_4f3523a4c652_10 f :=
  opposed_iff _ _
example : probes check_4f3523a4c652_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e474f2f2ce4
原文节选
第十三条（节选）　血站在采集血液前，必须对献血者免费进行必要的健康检查。
阶段义务
-/
def check_cb6714bc0a13_13 : Clause := .duty "血站在采集血液前" "" "对献血者免费进行必要的健康检查"
theorem rule_cb6714bc0a13_13 (f : Key → Fact) :
    evaluate check_cb6714bc0a13_13 f = .opposed ↔ Opposed check_cb6714bc0a13_13 f :=
  opposed_iff _ _
example : probes check_cb6714bc0a13_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第九条（节选）　县以上人民政府在安排公共投资和确定重大建设项目时，应当将增加就业岗位和合理配置人力资源作为公共投资和建设项目的重要内容。
阶段义务
-/
def check_baf4a6cf44c1_9 : Clause := .duty "县以上人民政府在安排公共投资和确定重大建设项目时" "" "将增加就业岗位和合理配置人力资源作为公共投资和建设项目的重要内容"
theorem rule_baf4a6cf44c1_9 (f : Key → Fact) :
    evaluate check_baf4a6cf44c1_9 f = .opposed ↔ Opposed check_baf4a6cf44c1_9 f :=
  opposed_iff _ _
example : probes check_baf4a6cf44c1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862ca1421d6
原文节选
第二十二条（节选）　未经依法登记和许可，不得从事人力资源服务活动。
批准或同意等前提
-/
def check_baf4a6cf44c1_22 : Clause := .ban "未经依法登记和许可" "" "从事人力资源服务活动"
theorem rule_baf4a6cf44c1_22 (f : Key → Fact) :
    evaluate check_baf4a6cf44c1_22 f = .opposed ↔ Opposed check_baf4a6cf44c1_22 f :=
  opposed_iff _ _
example : probes check_baf4a6cf44c1_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第二十三条（节选）　行政管理部门制定促进和规范中介组织发展的政策和措施时，应当征求行业协会的意见。
阶段义务
-/
def check_08781e342b86_23 : Clause := .duty "行政管理部门制定促进和规范中介组织发展的政策和措施时" "" "征求行业协会的意见"
theorem rule_08781e342b86_23 (f : Key → Fact) :
    evaluate check_08781e342b86_23 f = .opposed ↔ Opposed check_08781e342b86_23 f :=
  opposed_iff _ _
example : probes check_08781e342b86_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第十条（节选）　建设单位在工程项目批准后，应当配备相应的质量管理人员或者委托建设监理单位进行质量管理。
阶段义务
-/
def check_9b8b0c46fd08_10 : Clause := .duty "建设单位在工程项目批准后" "" "配备相应的质量管理人员或者委托建设监理单位进行质量管理"
theorem rule_9b8b0c46fd08_10 (f : Key → Fact) :
    evaluate check_9b8b0c46fd08_10 f = .opposed ↔ Opposed check_9b8b0c46fd08_10 f :=
  opposed_iff _ _
example : probes check_9b8b0c46fd08_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第二十五条（节选）　建设工程承包单位在向建设单位提交工程竣工验收报告时，应当向建设单位出具质量保修书。
阶段义务
-/
def check_9b8b0c46fd08_25 : Clause := .duty "建设工程承包单位在向建设单位提交工程竣工验收报告时" "" "向建设单位出具质量保修书"
theorem rule_9b8b0c46fd08_25 (f : Key → Fact) :
    evaluate check_9b8b0c46fd08_25 f = .opposed ↔ Opposed check_9b8b0c46fd08_25 f :=
  opposed_iff _ _
example : probes check_9b8b0c46fd08_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
原文节选
第六条（节选）　未经国务院或者省人民政府批准，不得设立开发区。
批准或同意等前提
-/
def check_520b224087ac_6 : Clause := .ban "未经国务院或者省人民政府批准" "" "设立开发区"
theorem rule_520b224087ac_6 (f : Key → Fact) :
    evaluate check_520b224087ac_6 f = .opposed ↔ Opposed check_520b224087ac_6 f :=
  opposed_iff _ _
example : probes check_520b224087ac_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十六条（节选）　志愿服务组织、志愿者在参加重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务时，应当接受有关人民政府设立的应急指挥机构的统一指挥、协调。
阶段义务
-/
def check_64cbf5323ab4_26 : Clause := .duty "志愿服务组织、志愿者在参加重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务时" "" "接受有关人民政府设立的应急指挥机构的统一指挥、协调"
theorem rule_64cbf5323ab4_26 (f : Key → Fact) :
    evaluate check_64cbf5323ab4_26 f = .opposed ↔ Opposed check_64cbf5323ab4_26 f :=
  opposed_iff _ _
example : probes check_64cbf5323ab4_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第二十七条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_64cbf5323ab4_27 : Clause := .duty "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_64cbf5323ab4_27 (f : Key → Fact) :
    evaluate check_64cbf5323ab4_27 f = .opposed ↔ Opposed check_64cbf5323ab4_27 f :=
  opposed_iff _ _
example : probes check_64cbf5323ab4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第六条（节选）　机关、企业事业单位在录（聘）用职工时，不得以生活习俗等理由拒绝录（聘）用散居少数民族公民。
阶段禁止
-/
def check_9c78eff26d9c_6 : Clause := .ban "机关、企业事业单位在录（聘）用职工时" "" "以生活习俗等理由拒绝录（聘）用散居少数民族公民"
theorem rule_9c78eff26d9c_6 (f : Key → Fact) :
    evaluate check_9c78eff26d9c_6 f = .opposed ↔ Opposed check_9c78eff26d9c_6 f :=
  opposed_iff _ _
example : probes check_9c78eff26d9c_6 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十条（节选）　在安排经济开发项目或者为经济不发达地区分配专项资金、扶贫资金、民族经费时，应当对民族乡给予必要的照顾。
阶段义务
-/
def check_9c78eff26d9c_10 : Clause := .duty "在安排经济开发项目或者为经济不发达地区分配专项资金、扶贫资金、民族经费时" "" "对民族乡给予必要的照顾"
theorem rule_9c78eff26d9c_10 (f : Key → Fact) :
    evaluate check_9c78eff26d9c_10 f = .opposed ↔ Opposed check_9c78eff26d9c_10 f :=
  opposed_iff _ _
example : probes check_9c78eff26d9c_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da2ad1c2d56
原文节选
第十一条（节选）　有关单位及林业经营者、管理者发现林业有害生物危害时，应当及时报告所在地林业主管部门。
阶段义务
-/
def check_a57b32c2d1d4_11 : Clause := .duty "有关单位及林业经营者、管理者发现林业有害生物危害时" "" "及时报告所在地林业主管部门"
theorem rule_a57b32c2d1d4_11 (f : Key → Fact) :
    evaluate check_a57b32c2d1d4_11 f = .opposed ↔ Opposed check_a57b32c2d1d4_11 f :=
  opposed_iff _ _
example : probes check_a57b32c2d1d4_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十八条（节选）　机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时，应当按照规定向有关单位或者档案馆移交档案。
阶段义务
-/
def check_d721387f8041_18 : Clause := .duty "机关、团体、企业事业单位和其他组织发生机构变动或者撤销、合并等情形时" "" "按照规定向有关单位或者档案馆移交档案"
theorem rule_d721387f8041_18 (f : Key → Fact) :
    evaluate check_d721387f8041_18 f = .opposed ↔ Opposed check_d721387f8041_18 f :=
  opposed_iff _ _
example : probes check_d721387f8041_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第十一条（节选）　准备结婚的男女双方在申请结婚登记前，应当到指定的医疗保健机构接受婚前医学检查。
阶段义务
-/
def check_e4c371b8f299_11 : Clause := .duty "准备结婚的男女双方在申请结婚登记前" "" "到指定的医疗保健机构接受婚前医学检查"
theorem rule_e4c371b8f299_11 (f : Key → Fact) :
    evaluate check_e4c371b8f299_11 f = .opposed ↔ Opposed check_e4c371b8f299_11 f :=
  opposed_iff _ _
example : probes check_e4c371b8f299_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十二条（节选）　婚姻登记管理机关办理结婚登记时，必须依法查验婚前医学检查证明或者医学鉴定证明并备案。
阶段义务
-/
def check_e4c371b8f299_32 : Clause := .duty "婚姻登记管理机关办理结婚登记时" "" "依法查验婚前医学检查证明或者医学鉴定证明并备案"
theorem rule_e4c371b8f299_32 (f : Key → Fact) :
    evaluate check_e4c371b8f299_32 f = .opposed ↔ Opposed check_e4c371b8f299_32 f :=
  opposed_iff _ _
example : probes check_e4c371b8f299_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十三条（节选）　计划生育行政部门审批、发放生育指标时，必须依法查验婚前医学检查证明或者医学鉴定证明。
阶段义务
-/
def check_e4c371b8f299_33 : Clause := .duty "计划生育行政部门审批、发放生育指标时" "" "依法查验婚前医学检查证明或者医学鉴定证明"
theorem rule_e4c371b8f299_33 (f : Key → Fact) :
    evaluate check_e4c371b8f299_33 f = .opposed ↔ Opposed check_e4c371b8f299_33 f :=
  opposed_iff _ _
example : probes check_e4c371b8f299_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f1c5f1e4f
原文节选
第三十四条（节选）　公安机关办理新生儿户籍登记时，必须依法查验新生儿《出生医学证明》。
阶段义务
-/
def check_e4c371b8f299_34 : Clause := .duty "公安机关办理新生儿户籍登记时" "" "依法查验新生儿《出生医学证明》"
theorem rule_e4c371b8f299_34 (f : Key → Fact) :
    evaluate check_e4c371b8f299_34 f = .opposed ↔ Opposed check_e4c371b8f299_34 f :=
  opposed_iff _ _
example : probes check_e4c371b8f299_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第六条（节选）　水行政主管部门等接到举报后，应当及时依法调查处理并将处理结果告知举报人。
阶段义务
-/
def check_9e757a629462_6 : Clause := .duty "水行政主管部门等接到举报后" "" "及时依法调查处理并将处理结果告知举报人"
theorem rule_9e757a629462_6 (f : Key → Fact) :
    evaluate check_9e757a629462_6 f = .opposed ↔ Opposed check_9e757a629462_6 f :=
  opposed_iff _ _
example : probes check_9e757a629462_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第二十二条（节选）　未经批准，任何单位和个人不得迁移国家基本水文测站。
批准或同意等前提
-/
def check_5448d1d67fce_22 : Clause := .ban "未经批准" "任何单位和个人" "迁移国家基本水文测站"
theorem rule_5448d1d67fce_22 (f : Key → Fact) :
    evaluate check_5448d1d67fce_22 f = .opposed ↔ Opposed check_5448d1d67fce_22 f :=
  opposed_iff _ _
example : probes check_5448d1d67fce_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
原文节选
第八条（节选）　流动人口中的育龄人员在离开常住户口所在地之前，应当按照有关规定申领《流动人口计划生育证明》。
阶段义务
-/
def check_b3c01b660b25_8 : Clause := .duty "流动人口中的育龄人员在离开常住户口所在地之前" "" "按照有关规定申领《流动人口计划生育证明》"
theorem rule_b3c01b660b25_8 (f : Key → Fact) :
    evaluate check_b3c01b660b25_8 f = .opposed ↔ Opposed check_b3c01b660b25_8 f :=
  opposed_iff _ _
example : probes check_b3c01b660b25_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十二条（节选）　测绘人员进行测绘地理信息活动时，应当持有依法取得的测绘作业证件。
阶段义务
-/
def check_fa85c2912a87_22 : Clause := .duty "测绘人员进行测绘地理信息活动时" "" "持有依法取得的测绘作业证件"
theorem rule_fa85c2912a87_22 (f : Key → Fact) :
    evaluate check_fa85c2912a87_22 f = .opposed ↔ Opposed check_fa85c2912a87_22 f :=
  opposed_iff _ _
example : probes check_fa85c2912a87_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十四条（节选）　价格变动时，应当及时调整标价。
阶段义务
-/
def check_7a9adcfda7c8_14 : Clause := .duty "价格变动时" "" "及时调整标价"
theorem rule_7a9adcfda7c8_14 (f : Key → Fact) :
    evaluate check_7a9adcfda7c8_14 f = .opposed ↔ Opposed check_7a9adcfda7c8_14 f :=
  opposed_iff _ _
example : probes check_7a9adcfda7c8_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第三十条（节选）　餐饮业经营者承办婚宴等活动时，不得限定消费者接受指定的婚庆公司或者其他服务公司的服务。
阶段禁止
-/
def check_7a9adcfda7c8_30 : Clause := .ban "餐饮业经营者承办婚宴等活动时" "" "限定消费者接受指定的婚庆公司或者其他服务公司的服务"
theorem rule_7a9adcfda7c8_30 (f : Key → Fact) :
    evaluate check_7a9adcfda7c8_30 f = .opposed ↔ Opposed check_7a9adcfda7c8_30 f :=
  opposed_iff _ _
example : probes check_7a9adcfda7c8_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第十八条（节选）　船舶在渔港水域航行、作业、停泊时，不得损坏其安全设施和作业设施。
阶段禁止
-/
def check_6749f98a0a72_18 : Clause := .ban "船舶在渔港水域航行、作业、停泊时" "" "损坏其安全设施和作业设施"
theorem rule_6749f98a0a72_18 (f : Key → Fact) :
    evaluate check_6749f98a0a72_18 f = .opposed ↔ Opposed check_6749f98a0a72_18 f :=
  opposed_iff _ _
example : probes check_6749f98a0a72_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第三十三条（节选）　省林业草原主管部门在批准修复方案前，应当征求同级自然资源、水行政、住房城乡建设、生态环境、农业农村等主管部门的意见。
阶段义务
-/
def check_bf7631348d3d_33 : Clause := .duty "省林业草原主管部门在批准修复方案前" "" "征求同级自然资源、水行政、住房城乡建设、生态环境、农业农村等主管部门的意见"
theorem rule_bf7631348d3d_33 (f : Key → Fact) :
    evaluate check_bf7631348d3d_33 f = .opposed ↔ Opposed check_bf7631348d3d_33 f :=
  opposed_iff _ _
example : probes check_bf7631348d3d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第十九条（节选）　煤矿企业发生生产安全事故后，事故现场有关人员应当立即报告本企业负责人。
阶段义务
-/
def check_80cae21d12f7_19 : Clause := .duty "煤矿企业发生生产安全事故后" "事故现场有关人员" "立即报告本企业负责人"
theorem rule_80cae21d12f7_19 (f : Key → Fact) :
    evaluate check_80cae21d12f7_19 f = .opposed ↔ Opposed check_80cae21d12f7_19 f :=
  opposed_iff _ _
example : probes check_80cae21d12f7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省牛河梁遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b341cc2086fa9
原文节选
第九条（节选）　在牛河梁遗址建设控制地带内进行工程建设前，应当进行考古勘探、文物影响评估。
阶段义务
-/
def check_0d324779ffc9_9 : Clause := .duty "在牛河梁遗址建设控制地带内进行工程建设前" "" "进行考古勘探、文物影响评估"
theorem rule_0d324779ffc9_9 (f : Key → Fact) :
    evaluate check_0d324779ffc9_9 f = .opposed ↔ Opposed check_0d324779ffc9_9 f :=
  opposed_iff _ _
example : probes check_0d324779ffc9_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第十四条（节选）　城乡规划行政主管部门在规划许可、竣工验收过程中，应当对物业服务用房建筑面积、位置等作为规划设计指标进行审查。
阶段义务
-/
def check_c717c743a0b1_14 : Clause := .duty "城乡规划行政主管部门在规划许可、竣工验收过程中" "" "对物业服务用房建筑面积、位置等作为规划设计指标进行审查"
theorem rule_c717c743a0b1_14 (f : Key → Fact) :
    evaluate check_c717c743a0b1_14 f = .opposed ↔ Opposed check_c717c743a0b1_14 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第四十三条（节选）　建设单位组织项目工程验收和分户验收时，应当通知物业服务企业参加。
阶段义务
-/
def check_c717c743a0b1_43 : Clause := .duty "建设单位组织项目工程验收和分户验收时" "" "通知物业服务企业参加"
theorem rule_c717c743a0b1_43 (f : Key → Fact) :
    evaluate check_c717c743a0b1_43 f = .opposed ↔ Opposed check_c717c743a0b1_43 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第五十条（节选）　业主大会成立后，应当根据业主大会的决定选择物业管理方式。
阶段义务
-/
def check_c717c743a0b1_50 : Clause := .duty "业主大会成立后" "" "根据业主大会的决定选择物业管理方式"
theorem rule_c717c743a0b1_50 (f : Key → Fact) :
    evaluate check_c717c743a0b1_50 f = .opposed ↔ Opposed check_c717c743a0b1_50 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第五十四条（节选）　在物业服务合同解除或者终止前，原物业服务企业不得擅自撤离物业管理区域、停止物业服务。
阶段禁止
-/
def check_c717c743a0b1_54 : Clause := .ban "在物业服务合同解除或者终止前" "原物业服务企业" "擅自撤离物业管理区域、停止物业服务"
theorem rule_c717c743a0b1_54 (f : Key → Fact) :
    evaluate check_c717c743a0b1_54 f = .opposed ↔ Opposed check_c717c743a0b1_54 f :=
  opposed_iff _ _
example : probes check_c717c743a0b1_54 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第七条（节选）　相关规划调整涉及电力设施时，应当征求电力管理部门意见。
阶段义务
-/
def check_28c7987d7db7_7 : Clause := .duty "相关规划调整涉及电力设施时" "" "征求电力管理部门意见"
theorem rule_28c7987d7db7_7 (f : Key → Fact) :
    evaluate check_28c7987d7db7_7 f = .opposed ↔ Opposed check_28c7987d7db7_7 f :=
  opposed_iff _ _
example : probes check_28c7987d7db7_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第十五条（节选）　畜禽收购单位和个人在收购前，应当查验养殖场、养殖小区、养殖专业户的兽药、饲料和饲料添加剂等使用情况记录。
阶段义务
-/
def check_95a90ad40c50_15 : Clause := .duty "畜禽收购单位和个人在收购前" "" "查验养殖场、养殖小区、养殖专业户的兽药、饲料和饲料添加剂等使用情况记录"
theorem rule_95a90ad40c50_15 (f : Key → Fact) :
    evaluate check_95a90ad40c50_15 f = .opposed ↔ Opposed check_95a90ad40c50_15 f :=
  opposed_iff _ _
example : probes check_95a90ad40c50_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十条（节选）　未经权利人许可，不得对体育赛事等活动及相关产品进行商业使用。
批准或同意等前提
-/
def check_250f920bf3a6_30 : Clause := .ban "未经权利人许可" "" "对体育赛事等活动及相关产品进行商业使用"
theorem rule_250f920bf3a6_30 (f : Key → Fact) :
    evaluate check_250f920bf3a6_30 f = .opposed ↔ Opposed check_250f920bf3a6_30 f :=
  opposed_iff _ _
example : probes check_250f920bf3a6_30 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第九条（节选）　石油勘探开发单位在勘探开发作业前，应当向所在地市、县人民政府生态环境主管部门申领污染物排放许可证。
阶段义务
-/
def check_3003a132e844_9 : Clause := .duty "石油勘探开发单位在勘探开发作业前" "" "向所在地市、县人民政府生态环境主管部门申领污染物排放许可证"
theorem rule_3003a132e844_9 (f : Key → Fact) :
    evaluate check_3003a132e844_9 f = .opposed ↔ Opposed check_3003a132e844_9 f :=
  opposed_iff _ _
example : probes check_3003a132e844_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第二十条（节选）　公安机关查处涉嫌违法犯罪行为时，互联网服务提供者和联网使用单位应当提供有关信息、资料、数据文件和原始记录。
阶段义务
-/
def check_f66d40c6aacc_20 : Clause := .duty "公安机关查处涉嫌违法犯罪行为时" "互联网服务提供者和联网使用单位" "提供有关信息、资料、数据文件和原始记录"
theorem rule_f66d40c6aacc_20 (f : Key → Fact) :
    evaluate check_f66d40c6aacc_20 f = .opposed ↔ Opposed check_f66d40c6aacc_20 f :=
  opposed_iff _ _
example : probes check_f66d40c6aacc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十八条（节选）　计量监督执法人员执行职务时，必须出示行政执法证件。
阶段义务
-/
def check_f7b27afeea21_28 : Clause := .duty "计量监督执法人员执行职务时" "" "出示行政执法证件"
theorem rule_f7b27afeea21_28 (f : Key → Fact) :
    evaluate check_f7b27afeea21_28 f = .opposed ↔ Opposed check_f7b27afeea21_28 f :=
  opposed_iff _ _
example : probes check_f7b27afeea21_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第三十三条（节选）　计量纠纷的当事人、仲裁机构或者人民法院需要对计量器具进行仲裁检定时，应当由计量行政部门指定或者委托具有检测能力的计量检定机构进行。
阶段义务
-/
def check_f7b27afeea21_33 : Clause := .duty "计量纠纷的当事人、仲裁机构或者人民法院需要对计量器具进行仲裁检定时" "" "由计量行政部门指定或者委托具有检测能力的计量检定机构进行"
theorem rule_f7b27afeea21_33 (f : Key → Fact) :
    evaluate check_f7b27afeea21_33 f = .opposed ↔ Opposed check_f7b27afeea21_33 f :=
  opposed_iff _ _
example : probes check_f7b27afeea21_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第八条（节选）　县级以上人民政府向同级人民代表大会及其常务委员会报告财政工作时，应当包括有关财政监督的情况。
阶段义务
-/
def check_3a5c9980dd4d_8 : Clause := .duty "县级以上人民政府向同级人民代表大会及其常务委员会报告财政工作时" "" "包括有关财政监督的情况"
theorem rule_3a5c9980dd4d_8 (f : Key → Fact) :
    evaluate check_3a5c9980dd4d_8 f = .opposed ↔ Opposed check_3a5c9980dd4d_8 f :=
  opposed_iff _ _
example : probes check_3a5c9980dd4d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十六条（节选）　公安机关、移民管理机构的车辆、船舶进入边境地区的生产作业、自然保护、旅游开发等区域依法执行任务时，相关单位和人员应当予以配合。
阶段义务
-/
def check_3f707828146f_16 : Clause := .duty "公安机关、移民管理机构的车辆、船舶进入边境地区的生产作业、自然保护、旅游开发等区域依法执行任务时" "相关单位和人员" "予以配合"
theorem rule_3f707828146f_16 (f : Key → Fact) :
    evaluate check_3f707828146f_16 f = .opposed ↔ Opposed check_3f707828146f_16 f :=
  opposed_iff _ _
example : probes check_3f707828146f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第十九条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_d654b16c1caf_19 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_d654b16c1caf_19 (f : Key → Fact) :
    evaluate check_d654b16c1caf_19 f = .opposed ↔ Opposed check_d654b16c1caf_19 f :=
  opposed_iff _ _
example : probes check_d654b16c1caf_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第三十二条（节选）　带有邮政专用标志的车船进出港口、通过渡口时，应当优先放行。
阶段义务
-/
def check_d654b16c1caf_32 : Clause := .duty "带有邮政专用标志的车船进出港口、通过渡口时" "" "优先放行"
theorem rule_d654b16c1caf_32 (f : Key → Fact) :
    evaluate check_d654b16c1caf_32 f = .opposed ↔ Opposed check_d654b16c1caf_32 f :=
  opposed_iff _ _
example : probes check_d654b16c1caf_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十七条（节选）　破坏性地震发生后，省人民政府应当及时组织地震、财政、发展改革、住房和城乡建设、民政等有关部门对地震灾害损失进行调查评估。
阶段义务
-/
def check_9b485d3d8e26_37 : Clause := .duty "破坏性地震发生后" "省人民政府" "及时组织地震、财政、发展改革、住房和城乡建设、民政等有关部门对地震灾害损失进行调查评估"
theorem rule_9b485d3d8e26_37 (f : Key → Fact) :
    evaluate check_9b485d3d8e26_37 f = .opposed ↔ Opposed check_9b485d3d8e26_37 f :=
  opposed_iff _ _
example : probes check_9b485d3d8e26_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十二条（节选）　省、市、县人民政府出台事关本行政区域经济社会发展全局、涉及群众切身利益的重大财税政策前，应当向本级人民代表大会常务委员会报告。
阶段义务
-/
def check_1310e570443d_12 : Clause := .duty "省、市、县人民政府出台事关本行政区域经济社会发展全局、涉及群众切身利益的重大财税政策前" "" "向本级人民代表大会常务委员会报告"
theorem rule_1310e570443d_12 (f : Key → Fact) :
    evaluate check_1310e570443d_12 f = .opposed ↔ Opposed check_1310e570443d_12 f :=
  opposed_iff _ _
example : probes check_1310e570443d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第十七条（节选）　开展预算草案初步方案审查时，应当对部门预算草案初步方案进行审查。
阶段义务
-/
def check_1310e570443d_17 : Clause := .duty "开展预算草案初步方案审查时" "" "对部门预算草案初步方案进行审查"
theorem rule_1310e570443d_17 (f : Key → Fact) :
    evaluate check_1310e570443d_17 f = .opposed ↔ Opposed check_1310e570443d_17 f :=
  opposed_iff _ _
example : probes check_1310e570443d_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十三条（节选）　开展决算草案审查时，应当对部门决算草案进行审查。
阶段义务
-/
def check_1310e570443d_33 : Clause := .duty "开展决算草案审查时" "" "对部门决算草案进行审查"
theorem rule_1310e570443d_33 (f : Key → Fact) :
    evaluate check_1310e570443d_33 f = .opposed ↔ Opposed check_1310e570443d_33 f :=
  opposed_iff _ _
example : probes check_1310e570443d_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第四十六条（节选）　省、市、县人民政府审计部门在研究提出下一年度审计监督重点内容和重点项目时，应当征求本级人民代表大会有关专门委员会、常务委员会有关工作机构的意见。
阶段义务
-/
def check_1310e570443d_46 : Clause := .duty "省、市、县人民政府审计部门在研究提出下一年度审计监督重点内容和重点项目时" "" "征求本级人民代表大会有关专门委员会、常务委员会有关工作机构的意见"
theorem rule_1310e570443d_46 (f : Key → Fact) :
    evaluate check_1310e570443d_46 f = .opposed ↔ Opposed check_1310e570443d_46 f :=
  opposed_iff _ _
example : probes check_1310e570443d_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第七条（节选）　高速公路养护作业人员作业时，应当穿着统一的安全标志服。
阶段义务
-/
def check_8f1a263e830b_7 : Clause := .duty "高速公路养护作业人员作业时" "" "穿着统一的安全标志服"
theorem rule_8f1a263e830b_7 (f : Key → Fact) :
    evaluate check_8f1a263e830b_7 f = .opposed ↔ Opposed check_8f1a263e830b_7 f :=
  opposed_iff _ _
example : probes check_8f1a263e830b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十三条（节选）　未经省高速公路管理部门批准，任何单位和个人不得在高速公路用地及收费站等设施上设置标志牌、广告牌、张贴标语和宣传物品。
批准或同意等前提
-/
def check_8f1a263e830b_13 : Clause := .ban "未经省高速公路管理部门批准" "任何单位和个人" "在高速公路用地及收费站等设施上设置标志牌、广告牌、张贴标语和宣传物品"
theorem rule_8f1a263e830b_13 (f : Key → Fact) :
    evaluate check_8f1a263e830b_13 f = .opposed ↔ Opposed check_8f1a263e830b_13 f :=
  opposed_iff _ _
example : probes check_8f1a263e830b_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十九条（节选）　车辆行驶中需要变更车道时，必须提前开启转向灯。
阶段义务
-/
def check_8f1a263e830b_19 : Clause := .duty "车辆行驶中需要变更车道时" "" "提前开启转向灯"
theorem rule_8f1a263e830b_19 (f : Key → Fact) :
    evaluate check_8f1a263e830b_19 f = .opposed ↔ Opposed check_8f1a263e830b_19 f :=
  opposed_iff _ _
example : probes check_8f1a263e830b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十二条（节选）　进入行车道时，不得妨碍其他车辆的正常行驶。
阶段禁止
-/
def check_8f1a263e830b_22 : Clause := .ban "进入行车道时" "" "妨碍其他车辆的正常行驶"
theorem rule_8f1a263e830b_22 (f : Key → Fact) :
    evaluate check_8f1a263e830b_22 f = .opposed ↔ Opposed check_8f1a263e830b_22 f :=
  opposed_iff _ _
example : probes check_8f1a263e830b_22 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第二十四条（节选）　遇有雨、雪、雾天影响车辆正常行驶时，公安交通管理部门应当限制车速。
阶段义务
-/
def check_8f1a263e830b_24 : Clause := .duty "遇有雨、雪、雾天影响车辆正常行驶时" "公安交通管理部门" "限制车速"
theorem rule_8f1a263e830b_24 (f : Key → Fact) :
    evaluate check_8f1a263e830b_24 f = .opposed ↔ Opposed check_8f1a263e830b_24 f :=
  opposed_iff _ _
example : probes check_8f1a263e830b_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第二十七条（节选）　自然资源、农业农村、水行政等部门按照要求开展联合检查时，应当依法对黑土地数量、质量、生态以及资金投入和使用效果、保护激励政策、农业投入品使用等情况进行监督检查。
阶段义务
-/
def check_84b33b841b09_27 : Clause := .duty "自然资源、农业农村、水行政等部门按照要求开展联合检查时" "" "依法对黑土地数量、质量、生态以及资金投入和使用效果、保护激励政策、农业投入品使用等情况进行监督检查"
theorem rule_84b33b841b09_27 (f : Key → Fact) :
    evaluate check_84b33b841b09_27 f = .opposed ↔ Opposed check_84b33b841b09_27 f :=
  opposed_iff _ _
example : probes check_84b33b841b09_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
