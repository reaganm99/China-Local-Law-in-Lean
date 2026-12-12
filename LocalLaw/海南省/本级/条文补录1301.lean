import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第九条（节选）　禁止在万泉河的河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
直接禁止行为
-/
def check_d858a1088755_9 : Rule := ⟨.direct, "", "", "在万泉河的河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_d858a1088755_9 (e : Evidence) :
    review check_d858a1088755_9 e = .conflict ↔ conflictFacts check_d858a1088755_9 e :=
  conflict_iff check_d858a1088755_9 e
example : tests check_d858a1088755_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十四条（节选）　禁止在博鳌亚洲论坛会址所在水域新建排污口；
直接禁止行为
-/
def check_d858a1088755_24 : Rule := ⟨.direct, "", "", "在博鳌亚洲论坛会址所在水域新建排污口"⟩
theorem rule_d858a1088755_24 (e : Evidence) :
    review check_d858a1088755_24 e = .conflict ↔ conflictFacts check_d858a1088755_24 e :=
  conflict_iff check_d858a1088755_24 e
example : tests check_d858a1088755_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第三十条（节选）　乡镇人民代表大会主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_3763467d367c_30 : Rule := ⟨.direct, "乡镇人民代表大会主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_3763467d367c_30 (e : Evidence) :
    review check_3763467d367c_30 e = .conflict ↔ conflictFacts check_3763467d367c_30 e :=
  conflict_iff check_3763467d367c_30 e
example : tests check_3763467d367c_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十条（节选）　被检查单位和个人不得拒绝和干扰抽查。
直接禁止行为
-/
def check_817c99c75cae_10 : Rule := ⟨.direct, "被检查单位和个人", "", "拒绝和干扰抽查"⟩
theorem rule_817c99c75cae_10 (e : Evidence) :
    review check_817c99c75cae_10 e = .conflict ↔ conflictFacts check_817c99c75cae_10 e :=
  conflict_iff check_817c99c75cae_10 e
example : tests check_817c99c75cae_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff80818182258144018272bdd3a571e9
原文节选
第二十一条（节选）　省人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_172da9795a45_21 : Rule := ⟨.direct, "省人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_172da9795a45_21 (e : Evidence) :
    review check_172da9795a45_21 e = .conflict ↔ conflictFacts check_172da9795a45_21 e :=
  conflict_iff check_172da9795a45_21 e
example : tests check_172da9795a45_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第四条（节选）　不得损害国家利益、社会公共利益、职工和他人的合法权益。
直接禁止行为
-/
def check_a1b660aa61e4_4 : Rule := ⟨.direct, "", "", "损害国家利益、社会公共利益、职工和他人的合法权益"⟩
theorem rule_a1b660aa61e4_4 (e : Evidence) :
    review check_a1b660aa61e4_4 e = .conflict ↔ conflictFacts check_a1b660aa61e4_4 e :=
  conflict_iff check_a1b660aa61e4_4 e
example : tests check_a1b660aa61e4_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第九条（节选）　没有法律、法规的依据，不得作出减损企业和企业经营者权利或者增加其义务的规定。
直接禁止行为
-/
def check_a1b660aa61e4_9 : Rule := ⟨.direct, "没有法律、法规的依据，", "", "作出减损企业和企业经营者权利或者增加其义务的规定"⟩
theorem rule_a1b660aa61e4_9 (e : Evidence) :
    review check_a1b660aa61e4_9 e = .conflict ↔ conflictFacts check_a1b660aa61e4_9 e :=
  conflict_iff check_a1b660aa61e4_9 e
example : tests check_a1b660aa61e4_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018272b5cc045921
原文节选
第十条（节选）　国家机关、工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会及其工作人员不得干扰企业正常生产经营活动或者侵害企业和企业经营者合法权益。
直接禁止行为
-/
def check_a1b660aa61e4_10 : Rule := ⟨.direct, "国家机关、工商业联合会（总商会）、企业联合会（企业家协会）和其他行业协会及其工作人员", "", "干扰企业正常生产经营活动或者侵害企业和企业经营者合法权益"⟩
theorem rule_a1b660aa61e4_10 (e : Evidence) :
    review check_a1b660aa61e4_10 e = .conflict ↔ conflictFacts check_a1b660aa61e4_10 e :=
  conflict_iff check_a1b660aa61e4_10 e
example : tests check_a1b660aa61e4_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第十八条（节选）　职工代表大会在职权范围内依法作出的决议、决定和通过的事项具有约束力，非经职工代表大会同意不得变更或者撤销。
直接禁止行为
-/
def check_3d9a3046d31d_18 : Rule := ⟨.direct, "职工代表大会在职权范围内依法作出的决议、决定和通过的事项具有约束力，非经职工代表大会同意", "", "变更或者撤销"⟩
theorem rule_3d9a3046d31d_18 (e : Evidence) :
    review check_3d9a3046d31d_18 e = .conflict ↔ conflictFacts check_3d9a3046d31d_18 e :=
  conflict_iff check_3d9a3046d31d_18 e
example : tests check_3d9a3046d31d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01976305225200ce
原文节选
第十三条（节选）　公安机关各警种、部门和基层所队不得自行组织招聘辅警。
直接禁止行为
-/
def check_1f63e24732fc_13 : Rule := ⟨.direct, "公安机关各警种、部门和基层所队", "", "自行组织招聘辅警"⟩
theorem rule_1f63e24732fc_13 (e : Evidence) :
    review check_1f63e24732fc_13 e = .conflict ↔ conflictFacts check_1f63e24732fc_13 e :=
  conflict_iff check_1f63e24732fc_13 e
example : tests check_1f63e24732fc_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第七条（节选）　禁止生产、销售假冒伪劣的农业机械产品。
直接禁止行为
-/
def check_3f7d5215997a_7 : Rule := ⟨.direct, "", "", "生产、销售假冒伪劣的农业机械产品"⟩
theorem rule_3f7d5215997a_7 (e : Evidence) :
    review check_3f7d5215997a_7 e = .conflict ↔ conflictFacts check_3f7d5215997a_7 e :=
  conflict_iff check_3f7d5215997a_7 e
example : tests check_3f7d5215997a_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第八条（节选）　禁止生产、销售国家已明令淘汰的农业机械。
直接禁止行为
-/
def check_3f7d5215997a_8 : Rule := ⟨.direct, "", "", "生产、销售国家已明令淘汰的农业机械"⟩
theorem rule_3f7d5215997a_8 (e : Evidence) :
    review check_3f7d5215997a_8 e = .conflict ↔ conflictFacts check_3f7d5215997a_8 e :=
  conflict_iff check_3f7d5215997a_8 e
example : tests check_3f7d5215997a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第十一条（节选）　禁止任何单位和个人对农业机械进行危及作业安全的拼装和改制。
直接禁止行为
-/
def check_3f7d5215997a_11 : Rule := ⟨.direct, "", "", "任何单位和个人对农业机械进行危及作业安全的拼装和改制"⟩
theorem rule_3f7d5215997a_11 (e : Evidence) :
    review check_3f7d5215997a_11 e = .conflict ↔ conflictFacts check_3f7d5215997a_11 e :=
  conflict_iff check_3f7d5215997a_11 e
example : tests check_3f7d5215997a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc60ad8354ea1
原文节选
第二十条（节选）　农业机械经营者不得哄抬服务价格或欺诈用户。
直接禁止行为
-/
def check_3f7d5215997a_20 : Rule := ⟨.direct, "农业机械经营者", "", "哄抬服务价格或欺诈用户"⟩
theorem rule_3f7d5215997a_20 (e : Evidence) :
    review check_3f7d5215997a_20 e = .conflict ↔ conflictFacts check_3f7d5215997a_20 e :=
  conflict_iff check_3f7d5215997a_20 e
example : tests check_3f7d5215997a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第三十五条（节选）　保护南繁知识产权和商业秘密，禁止侵犯南繁单位和个人的南繁材料、品种亲本和植物新品种。
直接禁止行为
-/
def check_d9e6a14006ed_35 : Rule := ⟨.direct, "保护南繁知识产权和商业秘密，", "", "侵犯南繁单位和个人的南繁材料、品种亲本和植物新品种"⟩
theorem rule_d9e6a14006ed_35 (e : Evidence) :
    review check_d9e6a14006ed_35 e = .conflict ↔ conflictFacts check_d9e6a14006ed_35 e :=
  conflict_iff check_d9e6a14006ed_35 e
example : tests check_d9e6a14006ed_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第十一条（节选）　禁止向流域内水体排放、倾倒工业废渣、城镇垃圾和其他废弃物。
直接禁止行为
-/
def check_85a1932dad39_11 : Rule := ⟨.direct, "", "", "向流域内水体排放、倾倒工业废渣、城镇垃圾和其他废弃物"⟩
theorem rule_85a1932dad39_11 (e : Evidence) :
    review check_85a1932dad39_11 e = .conflict ↔ conflictFacts check_85a1932dad39_11 e :=
  conflict_iff check_85a1932dad39_11 e
example : tests check_85a1932dad39_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第二十三条（节选）　禁止在南渡江的河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动。
直接禁止行为
-/
def check_85a1932dad39_23 : Rule := ⟨.direct, "", "", "在南渡江的河道管理范围内建设妨碍行洪的建筑物、构筑物以及从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动"⟩
theorem rule_85a1932dad39_23 (e : Evidence) :
    review check_85a1932dad39_23 e = .conflict ↔ conflictFacts check_85a1932dad39_23 e :=
  conflict_iff check_85a1932dad39_23 e
example : tests check_85a1932dad39_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十六条（节选）　公民参加县乡两级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_0c99e12c1a6d_36 : Rule := ⟨.direct, "公民参加县乡两级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_0c99e12c1a6d_36 (e : Evidence) :
    review check_0c99e12c1a6d_36 e = .conflict ↔ conflictFacts check_0c99e12c1a6d_36 e :=
  conflict_iff check_0c99e12c1a6d_36 e
example : tests check_0c99e12c1a6d_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第四十六条（节选）　证人不得作伪证。
直接禁止行为
-/
def check_21ef2179a007_46 : Rule := ⟨.direct, "证人", "", "作伪证"⟩
theorem rule_21ef2179a007_46 (e : Evidence) :
    review check_21ef2179a007_46 e = .conflict ↔ conflictFacts check_21ef2179a007_46 e :=
  conflict_iff check_21ef2179a007_46 e
example : tests check_21ef2179a007_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第十一条（节选）　地方志资料所有人或者持有人不得故意提供虚假资料。
直接禁止行为
-/
def check_2cb58eb95cb1_11 : Rule := ⟨.direct, "地方志资料所有人或者持有人", "", "故意提供虚假资料"⟩
theorem rule_2cb58eb95cb1_11 (e : Evidence) :
    review check_2cb58eb95cb1_11 e = .conflict ↔ conflictFacts check_2cb58eb95cb1_11 e :=
  conflict_iff check_2cb58eb95cb1_11 e
example : tests check_2cb58eb95cb1_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第十七条（节选）　禁止履带式车辆、铁轮车和其他对道路有损坏的车辆在铺装路面的道路上行驶。
直接禁止行为
-/
def check_814bb514de71_17 : Rule := ⟨.direct, "", "", "履带式车辆、铁轮车和其他对道路有损坏的车辆在铺装路面的道路上行驶"⟩
theorem rule_814bb514de71_17 (e : Evidence) :
    review check_814bb514de71_17 e = .conflict ↔ conflictFacts check_814bb514de71_17 e :=
  conflict_iff check_814bb514de71_17 e
example : tests check_814bb514de71_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十五条（节选）　用人单位不得因缴纳基本医疗保险费而降低其从业人员工资标准。
直接禁止行为
-/
def check_42f4603e0bfc_15 : Rule := ⟨.direct, "用人单位", "", "因缴纳基本医疗保险费而降低其从业人员工资标准"⟩
theorem rule_42f4603e0bfc_15 (e : Evidence) :
    review check_42f4603e0bfc_15 e = .conflict ↔ conflictFacts check_42f4603e0bfc_15 e :=
  conflict_iff check_42f4603e0bfc_15 e
example : tests check_42f4603e0bfc_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第十八条（节选）　基本医疗保险基金实行收支两条线管理，不得挪作他用。
直接禁止行为
-/
def check_42f4603e0bfc_18 : Rule := ⟨.direct, "基本医疗保险基金实行收支两条线管理，", "", "挪作他用"⟩
theorem rule_42f4603e0bfc_18 (e : Evidence) :
    review check_42f4603e0bfc_18 e = .conflict ↔ conflictFacts check_42f4603e0bfc_18 e :=
  conflict_iff check_42f4603e0bfc_18 e
example : tests check_42f4603e0bfc_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第二十六条（节选）　建成的绿地不得擅自改变绿地用途。
擅自行为限制
-/
def check_aeadc4615c3a_26 : Rule := ⟨.unilateral, "建成的绿地", "擅自", "改变绿地用途"⟩
theorem rule_aeadc4615c3a_26 (e : Evidence) :
    review check_aeadc4615c3a_26 e = .conflict ↔ conflictFacts check_aeadc4615c3a_26 e :=
  conflict_iff check_aeadc4615c3a_26 e
example : tests check_aeadc4615c3a_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第十六条（节选）　禁止进口、销售或者燃用不符合质量标准的煤炭；
直接禁止行为
-/
def check_2d7c3fc23df0_16 : Rule := ⟨.direct, "", "", "进口、销售或者燃用不符合质量标准的煤炭"⟩
theorem rule_2d7c3fc23df0_16 (e : Evidence) :
    review check_2d7c3fc23df0_16 e = .conflict ↔ conflictFacts check_2d7c3fc23df0_16 e :=
  conflict_iff check_2d7c3fc23df0_16 e
example : tests check_2d7c3fc23df0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十三条（节选）　电影、电视、音像制品、广播、报纸、书刊、网络等传播媒介所设各项栏目或者所刊登的各类作品中不得含有贬低损害女性人格的内容。
直接禁止行为
-/
def check_ca28d14acef3_23 : Rule := ⟨.direct, "电影、电视、音像制品、广播、报纸、书刊、网络等传播媒介所设各项栏目或者所刊登的各类作品中", "", "含有贬低损害女性人格的内容"⟩
theorem rule_ca28d14acef3_23 (e : Evidence) :
    review check_ca28d14acef3_23 e = .conflict ↔ conflictFacts check_ca28d14acef3_23 e :=
  conflict_iff check_ca28d14acef3_23 e
example : tests check_ca28d14acef3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省妇女权益保障若干规定》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841ddc75160357
原文节选
第二十八条（节选）　禁止干涉丧偶、离婚妇女的婚姻自由。
直接禁止行为
-/
def check_ca28d14acef3_28 : Rule := ⟨.direct, "", "", "干涉丧偶、离婚妇女的婚姻自由"⟩
theorem rule_ca28d14acef3_28 (e : Evidence) :
    review check_ca28d14acef3_28 e = .conflict ↔ conflictFacts check_ca28d14acef3_28 e :=
  conflict_iff check_ca28d14acef3_28 e
example : tests check_ca28d14acef3_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128006bf941be
原文节选
第六条（节选）　农村集体经济组织不得预留机动地。
直接禁止行为
-/
def check_12f4262db827_6 : Rule := ⟨.direct, "农村集体经济组织", "", "预留机动地"⟩
theorem rule_12f4262db827_6 (e : Evidence) :
    review check_12f4262db827_6 e = .conflict ↔ conflictFacts check_12f4262db827_6 e :=
  conflict_iff check_12f4262db827_6 e
example : tests check_12f4262db827_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十八条（节选）　与调查的问题有利害关系的人大常委会组成人员和其他人员不得参加调查委员会。
直接禁止行为
-/
def check_2bb9efee1002_38 : Rule := ⟨.direct, "与调查的问题有利害关系的人大常委会组成人员和其他人员", "", "参加调查委员会"⟩
theorem rule_2bb9efee1002_38 (e : Evidence) :
    review check_2bb9efee1002_38 e = .conflict ↔ conflictFacts check_2bb9efee1002_38 e :=
  conflict_iff check_2bb9efee1002_38 e
example : tests check_2bb9efee1002_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f973553a2b
原文节选
第十一条（节选）　国家机关及其他具有公共管理职能组织制发公文时，一般不得使用由字母构成或者其中包含字母的词语（以下简称字母词）；
直接禁止行为
-/
def check_93a2bf78f879_11 : Rule := ⟨.direct, "国家机关及其他具有公共管理职能组织制发公文时，一般", "", "使用由字母构成或者其中包含字母的词语（以下简称字母词）"⟩
theorem rule_93a2bf78f879_11 (e : Evidence) :
    review check_93a2bf78f879_11 e = .conflict ↔ conflictFacts check_93a2bf78f879_11 e :=
  conflict_iff check_93a2bf78f879_11 e
example : tests check_93a2bf78f879_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第二十九条（节选）　工会兴办的企业、事业单位的资产属工会所有，其他任何单位和个人不得侵占、挪用。
直接禁止行为
-/
def check_b30070b3e33a_29 : Rule := ⟨.direct, "工会兴办的企业、事业单位的资产属工会所有，其他任何单位和个人", "", "侵占、挪用"⟩
theorem rule_b30070b3e33a_29 (e : Evidence) :
    review check_b30070b3e33a_29 e = .conflict ↔ conflictFacts check_b30070b3e33a_29 e :=
  conflict_iff check_b30070b3e33a_29 e
example : tests check_b30070b3e33a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869fc07288e
原文节选
第六条（节选）　定期注册不合格或者逾期不注册的人员，不得从事教育教学工作。
直接禁止行为
-/
def check_bc78baa2e6bb_6 : Rule := ⟨.direct, "定期注册不合格或者逾期不注册的人员，", "", "从事教育教学工作"⟩
theorem rule_bc78baa2e6bb_6 (e : Evidence) :
    review check_bc78baa2e6bb_6 e = .conflict ↔ conflictFacts check_bc78baa2e6bb_6 e :=
  conflict_iff check_bc78baa2e6bb_6 e
example : tests check_bc78baa2e6bb_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二十三条（节选）　村民委员会决定的事项，不得与村民会议、村民代表会议的决定相抵触；
直接禁止行为
-/
def check_c0a2890281fb_23 : Rule := ⟨.direct, "村民委员会决定的事项，", "", "与村民会议、村民代表会议的决定相抵触"⟩
theorem rule_c0a2890281fb_23 (e : Evidence) :
    review check_c0a2890281fb_23 e = .conflict ↔ conflictFacts check_c0a2890281fb_23 e :=
  conflict_iff check_c0a2890281fb_23 e
example : tests check_c0a2890281fb_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第十三条（节选）　禁止顺坡耕种。
直接禁止行为
-/
def check_1a0fea2e80a9_13 : Rule := ⟨.direct, "", "", "顺坡耕种"⟩
theorem rule_1a0fea2e80a9_13 (e : Evidence) :
    review check_1a0fea2e80a9_13 e = .conflict ↔ conflictFacts check_1a0fea2e80a9_13 e :=
  conflict_iff check_1a0fea2e80a9_13 e
example : tests check_1a0fea2e80a9_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba7fbd82678b
原文节选
第十四条（节选）　禁止毁林、毁草开垦、烧荒。
直接禁止行为
-/
def check_1a0fea2e80a9_14 : Rule := ⟨.direct, "", "", "毁林、毁草开垦、烧荒"⟩
theorem rule_1a0fea2e80a9_14 (e : Evidence) :
    review check_1a0fea2e80a9_14 e = .conflict ↔ conflictFacts check_1a0fea2e80a9_14 e :=
  conflict_iff check_1a0fea2e80a9_14 e
example : tests check_1a0fea2e80a9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第十七条（节选）　有审批权的沿海县级以上人民政府不得超越批准权限化整为零审批。
直接禁止行为
-/
def check_8cd26a304bbc_17 : Rule := ⟨.direct, "有审批权的沿海县级以上人民政府", "", "超越批准权限化整为零审批"⟩
theorem rule_8cd26a304bbc_17 (e : Evidence) :
    review check_8cd26a304bbc_17 e = .conflict ↔ conflictFacts check_8cd26a304bbc_17 e :=
  conflict_iff check_8cd26a304bbc_17 e
example : tests check_8cd26a304bbc_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第八条（节选）　经营者不得强行销售、强行服务、强迫消费者接受其规定的不合理价格及其他不合理的条件。
直接禁止行为
-/
def check_f748abf5ed92_8 : Rule := ⟨.direct, "经营者", "", "强行销售、强行服务、强迫消费者接受其规定的不合理价格及其他不合理的条件"⟩
theorem rule_f748abf5ed92_8 (e : Evidence) :
    review check_f748abf5ed92_8 e = .conflict ↔ conflictFacts check_f748abf5ed92_8 e :=
  conflict_iff check_f748abf5ed92_8 e
example : tests check_f748abf5ed92_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二十五条（节选）　定置作业、地引网作业不得跨行政区域生产。
直接禁止行为
-/
def check_0e1f08581592_25 : Rule := ⟨.direct, "定置作业、地引网作业", "", "跨行政区域生产"⟩
theorem rule_0e1f08581592_25 (e : Evidence) :
    review check_0e1f08581592_25 e = .conflict ↔ conflictFacts check_0e1f08581592_25 e :=
  conflict_iff check_0e1f08581592_25 e
example : tests check_0e1f08581592_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十三条（节选）　禁止炸鱼、毒鱼、电力捕鱼。
直接禁止行为
-/
def check_0e1f08581592_33 : Rule := ⟨.direct, "", "", "炸鱼、毒鱼、电力捕鱼"⟩
theorem rule_0e1f08581592_33 (e : Evidence) :
    review check_0e1f08581592_33 e = .conflict ↔ conflictFacts check_0e1f08581592_33 e :=
  conflict_iff check_0e1f08581592_33 e
example : tests check_0e1f08581592_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第三十四条（节选）　在堤坝闸口及其上下游各200米水域内，禁止装网或者进行其他作业捕捞。
直接禁止行为
-/
def check_0e1f08581592_34 : Rule := ⟨.direct, "在堤坝闸口及其上下游各200米水域内，", "", "装网或者进行其他作业捕捞"⟩
theorem rule_0e1f08581592_34 (e : Evidence) :
    review check_0e1f08581592_34 e = .conflict ↔ conflictFacts check_0e1f08581592_34 e :=
  conflict_iff check_0e1f08581592_34 e
example : tests check_0e1f08581592_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十二条（节选）　已注册登记的机动车不得擅自加装、改装燃料种类、车身结构、外部照明和信号装置。
擅自行为限制
-/
def check_e83476478a4d_12 : Rule := ⟨.unilateral, "已注册登记的机动车", "擅自", "加装、改装燃料种类、车身结构、外部照明和信号装置"⟩
theorem rule_e83476478a4d_12 (e : Evidence) :
    review check_e83476478a4d_12 e = .conflict ↔ conflictFacts check_e83476478a4d_12 e :=
  conflict_iff check_e83476478a4d_12 e
example : tests check_e83476478a4d_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44a5f3461
原文节选
第十九条（节选）　改建或者扩建城市道路，不得挤占非机动车道、人行道供机动车通行。
直接禁止行为
-/
def check_e83476478a4d_19 : Rule := ⟨.direct, "改建或者扩建城市道路，", "", "挤占非机动车道、人行道供机动车通行"⟩
theorem rule_e83476478a4d_19 (e : Evidence) :
    review check_e83476478a4d_19 e = .conflict ↔ conflictFacts check_e83476478a4d_19 e :=
  conflict_iff check_e83476478a4d_19 e
example : tests check_e83476478a4d_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第六条（节选）　未持有本省常住户口或暂住证件的公民，不得在本省发动、组织、参加集会、游行、示威。
直接禁止行为
-/
def check_b0ec215c7918_6 : Rule := ⟨.direct, "未持有本省常住户口或暂住证件的公民，", "", "在本省发动、组织、参加集会、游行、示威"⟩
theorem rule_b0ec215c7918_6 (e : Evidence) :
    review check_b0ec215c7918_6 e = .conflict ↔ conflictFacts check_b0ec215c7918_6 e :=
  conflict_iff check_b0ec215c7918_6 e
example : tests check_b0ec215c7918_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第二十二条（节选）　外国人未经主管机关许可，不得参加当地公民的集会、游行、示威。
须事先办理手续
-/
def check_b0ec215c7918_22 : Rule := ⟨.prior .procedure, "外国人未经主管机关许可，", "未经主管机关许可", "参加当地公民的集会、游行、示威"⟩
theorem rule_b0ec215c7918_22 (e : Evidence) :
    review check_b0ec215c7918_22 e = .conflict ↔ conflictFacts check_b0ec215c7918_22 e :=
  conflict_iff check_b0ec215c7918_22 e
example : tests check_b0ec215c7918_22 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第十条（节选）　执收单位不得擅自改变政府非税收入项目的范围、标准、对象和期限；
擅自行为限制
-/
def check_0c926f0b3f59_10 : Rule := ⟨.unilateral, "执收单位", "擅自", "改变政府非税收入项目的范围、标准、对象和期限"⟩
theorem rule_0c926f0b3f59_10 (e : Evidence) :
    review check_0c926f0b3f59_10 e = .conflict ↔ conflictFacts check_0c926f0b3f59_10 e :=
  conflict_iff check_0c926f0b3f59_10 e
example : tests check_0c926f0b3f59_10 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb04f73beb
原文节选
第三十六条（节选）　情节严重的，三年内不得再确定其为代收银行。
直接禁止行为
-/
def check_0c926f0b3f59_36 : Rule := ⟨.direct, "情节严重的，三年内", "", "再确定其为代收银行"⟩
theorem rule_0c926f0b3f59_36 (e : Evidence) :
    review check_0c926f0b3f59_36 e = .conflict ↔ conflictFacts check_0c926f0b3f59_36 e :=
  conflict_iff check_0c926f0b3f59_36 e
example : tests check_0c926f0b3f59_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第二十八条（节选）　禁止伪造、涂改、转让、抵押、出借无线电台执照。
直接禁止行为
-/
def check_f42452526143_28 : Rule := ⟨.direct, "", "", "伪造、涂改、转让、抵押、出借无线电台执照"⟩
theorem rule_f42452526143_28 (e : Evidence) :
    review check_f42452526143_28 e = .conflict ↔ conflictFacts check_f42452526143_28 e :=
  conflict_iff check_f42452526143_28 e
example : tests check_f42452526143_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十二条（节选）　维修无线电发射设备，不得改变无线电主管部门核准的技术参数。
直接禁止行为
-/
def check_f42452526143_32 : Rule := ⟨.direct, "维修无线电发射设备，", "", "改变无线电主管部门核准的技术参数"⟩
theorem rule_f42452526143_32 (e : Evidence) :
    review check_f42452526143_32 e = .conflict ↔ conflictFacts check_f42452526143_32 e :=
  conflict_iff check_f42452526143_32 e
example : tests check_f42452526143_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第三十八条（节选）　在电磁环境保护区内不得设置、使用被保护台（站）以外的其他无线电台（站）；
直接禁止行为
-/
def check_f42452526143_38 : Rule := ⟨.direct, "在电磁环境保护区内", "", "设置、使用被保护台（站）以外的其他无线电台（站）"⟩
theorem rule_f42452526143_38 (e : Evidence) :
    review check_f42452526143_38 e = .conflict ↔ conflictFacts check_f42452526143_38 e :=
  conflict_iff check_f42452526143_38 e
example : tests check_f42452526143_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十六条（节选）　禁止擅自购买、设置、使用公众移动通信干扰器和屏蔽器。
擅自行为限制
-/
def check_f42452526143_46 : Rule := ⟨.unilateral, "", "擅自", "购买、设置、使用公众移动通信干扰器和屏蔽器"⟩
theorem rule_f42452526143_46 (e : Evidence) :
    review check_f42452526143_46 e = .conflict ↔ conflictFacts check_f42452526143_46 e :=
  conflict_iff check_f42452526143_46 e
example : tests check_f42452526143_46 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第八条（节选）　机动车所有人不得以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验。
直接禁止行为
-/
def check_020c32d3a2f5_8 : Rule := ⟨.direct, "机动车所有人", "", "以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验"⟩
theorem rule_020c32d3a2f5_8 (e : Evidence) :
    review check_020c32d3a2f5_8 e = .conflict ↔ conflictFacts check_020c32d3a2f5_8 e :=
  conflict_iff check_020c32d3a2f5_8 e
example : tests check_020c32d3a2f5_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十四条（节选）　禁止候选人或者候选人指使的人私下拉票。
直接禁止行为
-/
def check_95be9d924bec_24 : Rule := ⟨.direct, "", "", "候选人或者候选人指使的人私下拉票"⟩
theorem rule_95be9d924bec_24 (e : Evidence) :
    review check_95be9d924bec_24 e = .conflict ↔ conflictFacts check_95be9d924bec_24 e :=
  conflict_iff check_95be9d924bec_24 e
example : tests check_95be9d924bec_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十五条（节选）　候选人的近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_95be9d924bec_25 : Rule := ⟨.direct, "候选人的近亲属", "", "担任监票人、计票人"⟩
theorem rule_95be9d924bec_25 (e : Evidence) :
    review check_95be9d924bec_25 e = .conflict ↔ conflictFacts check_95be9d924bec_25 e :=
  conflict_iff check_95be9d924bec_25 e
example : tests check_95be9d924bec_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十八条（节选）　禁止在选举大会会场计票处外开启票箱。
直接禁止行为
-/
def check_95be9d924bec_28 : Rule := ⟨.direct, "", "", "在选举大会会场计票处外开启票箱"⟩
theorem rule_95be9d924bec_28 (e : Evidence) :
    review check_95be9d924bec_28 e = .conflict ↔ conflictFacts check_95be9d924bec_28 e :=
  conflict_iff check_95be9d924bec_28 e
example : tests check_95be9d924bec_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十二条（节选）　禁止在松涛水库饮用水水源保护区设置排污口。
直接禁止行为
-/
def check_112288aac7f6_12 : Rule := ⟨.direct, "", "", "在松涛水库饮用水水源保护区设置排污口"⟩
theorem rule_112288aac7f6_12 (e : Evidence) :
    review check_112288aac7f6_12 e = .conflict ↔ conflictFacts check_112288aac7f6_12 e :=
  conflict_iff check_112288aac7f6_12 e
example : tests check_112288aac7f6_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第十九条（节选）　在松涛水库保护范围内禁止使用机械在山坡开凿运木道路。
直接禁止行为
-/
def check_112288aac7f6_19 : Rule := ⟨.direct, "在松涛水库保护范围内", "", "使用机械在山坡开凿运木道路"⟩
theorem rule_112288aac7f6_19 (e : Evidence) :
    review check_112288aac7f6_19 e = .conflict ↔ conflictFacts check_112288aac7f6_19 e :=
  conflict_iff check_112288aac7f6_19 e
example : tests check_112288aac7f6_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省松涛水库生态环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b9ca8423c
原文节选
第二十条（节选）　禁止在松涛水库保护范围内毁林开垦、毁林造林、毁林套种、烧山开荒和在陡坡地铲草皮、挖树兜。
直接禁止行为
-/
def check_112288aac7f6_20 : Rule := ⟨.direct, "", "", "在松涛水库保护范围内毁林开垦、毁林造林、毁林套种、烧山开荒和在陡坡地铲草皮、挖树兜"⟩
theorem rule_112288aac7f6_20 (e : Evidence) :
    review check_112288aac7f6_20 e = .conflict ↔ conflictFacts check_112288aac7f6_20 e :=
  conflict_iff check_112288aac7f6_20 e
example : tests check_112288aac7f6_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第十五条（节选）　学校及其在职教师、其他工作人员不得设立校外托管机构。
直接禁止行为
-/
def check_07ca87ca45ce_15 : Rule := ⟨.direct, "学校及其在职教师、其他工作人员", "", "设立校外托管机构"⟩
theorem rule_07ca87ca45ce_15 (e : Evidence) :
    review check_07ca87ca45ce_15 e = .conflict ↔ conflictFacts check_07ca87ca45ce_15 e :=
  conflict_iff check_07ca87ca45ce_15 e
example : tests check_07ca87ca45ce_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十六条（节选）　在饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_92329498e39f_36 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_92329498e39f_36 (e : Evidence) :
    review check_92329498e39f_36 e = .conflict ↔ conflictFacts check_92329498e39f_36 e :=
  conflict_iff check_92329498e39f_36 e
example : tests check_92329498e39f_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十七条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_92329498e39f_37 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_92329498e39f_37 (e : Evidence) :
    review check_92329498e39f_37 e = .conflict ↔ conflictFacts check_92329498e39f_37 e :=
  conflict_iff check_92329498e39f_37 e
example : tests check_92329498e39f_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第三十九条（节选）　禁止在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_92329498e39f_39 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_92329498e39f_39 (e : Evidence) :
    review check_92329498e39f_39 e = .conflict ↔ conflictFacts check_92329498e39f_39 e :=
  conflict_iff check_92329498e39f_39 e
example : tests check_92329498e39f_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省永久基本农田保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170326981de4bec
原文节选
第十七条（节选）　禁止任何单位和个人占用永久基本农田发展林果业和挖塘养鱼。
直接禁止行为
-/
def check_64607af8c7d6_17 : Rule := ⟨.direct, "", "", "任何单位和个人占用永久基本农田发展林果业和挖塘养鱼"⟩
theorem rule_64607af8c7d6_17 (e : Evidence) :
    review check_64607af8c7d6_17 e = .conflict ↔ conflictFacts check_64607af8c7d6_17 e :=
  conflict_iff check_64607af8c7d6_17 e
example : tests check_64607af8c7d6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省沿海边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286909d027af
原文节选
第十六条（节选）　船舶及船主不得雇用无出海边防证件人员或者载运未持有有效身份证件人员出海。
直接禁止行为
-/
def check_6ac0902661c9_16 : Rule := ⟨.direct, "船舶及船主", "", "雇用无出海边防证件人员或者载运未持有有效身份证件人员出海"⟩
theorem rule_6ac0902661c9_16 (e : Evidence) :
    review check_6ac0902661c9_16 e = .conflict ↔ conflictFacts check_6ac0902661c9_16 e :=
  conflict_iff check_6ac0902661c9_16 e
example : tests check_6ac0902661c9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省沿海防护林建设与保护规定》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a3fd91883618
原文节选
第二十一条（节选）　在沿海防护林带内禁止新建、改建或者扩建挖塘养殖项目。
直接禁止行为
-/
def check_8e65e8c1b75f_21 : Rule := ⟨.direct, "在沿海防护林带内", "", "新建、改建或者扩建挖塘养殖项目"⟩
theorem rule_8e65e8c1b75f_21 (e : Evidence) :
    review check_8e65e8c1b75f_21 e = .conflict ↔ conflictFacts check_8e65e8c1b75f_21 e :=
  conflict_iff check_8e65e8c1b75f_21 e
example : tests check_8e65e8c1b75f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193af6a146456ea
原文节选
第十四条（节选）　禁止个人从事管道燃气经营活动。
直接禁止行为
-/
def check_1f668803a248_14 : Rule := ⟨.direct, "", "", "个人从事管道燃气经营活动"⟩
theorem rule_1f668803a248_14 (e : Evidence) :
    review check_1f668803a248_14 e = .conflict ↔ conflictFacts check_1f668803a248_14 e :=
  conflict_iff check_1f668803a248_14 e
example : tests check_1f668803a248_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第十八条（节选）　禁止在室内公共场所和公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所吸烟（含电子烟）。
直接禁止行为
-/
def check_1e8dbf9f5a46_18 : Rule := ⟨.direct, "", "", "在室内公共场所和公共交通工具内以及学校、幼儿园、医疗卫生机构等特殊场所吸烟（含电子烟）"⟩
theorem rule_1e8dbf9f5a46_18 (e : Evidence) :
    review check_1e8dbf9f5a46_18 e = .conflict ↔ conflictFacts check_1e8dbf9f5a46_18 e :=
  conflict_iff check_1e8dbf9f5a46_18 e
example : tests check_1e8dbf9f5a46_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十一条（节选）　禁止出售、购买、利用珊瑚礁、砗磲及其制品。
直接禁止行为
-/
def check_d6b24cae87af_11 : Rule := ⟨.direct, "", "", "出售、购买、利用珊瑚礁、砗磲及其制品"⟩
theorem rule_d6b24cae87af_11 (e : Evidence) :
    review check_d6b24cae87af_11 e = .conflict ↔ conflictFacts check_d6b24cae87af_11 e :=
  conflict_iff check_d6b24cae87af_11 e
example : tests check_d6b24cae87af_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省珊瑚礁和砗磲保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7540737cf
原文节选
第十五条（节选）　禁止在珊瑚礁自然保护区设置排污口。
直接禁止行为
-/
def check_d6b24cae87af_15 : Rule := ⟨.direct, "", "", "在珊瑚礁自然保护区设置排污口"⟩
theorem rule_d6b24cae87af_15 (e : Evidence) :
    review check_d6b24cae87af_15 e = .conflict ↔ conflictFacts check_d6b24cae87af_15 e :=
  conflict_iff check_d6b24cae87af_15 e
example : tests check_d6b24cae87af_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省生态环境监测和评价规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a100e48d2506e
原文节选
第八条（节选）　任何单位和个人不得擅自移动、损毁、掩盖、涂改生态环境质量监测站（点）保护界桩和标识牌；
擅自行为限制
-/
def check_764739cdae21_8 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "移动、损毁、掩盖、涂改生态环境质量监测站（点）保护界桩和标识牌"⟩
theorem rule_764739cdae21_8 (e : Evidence) :
    review check_764739cdae21_8 e = .conflict ↔ conflictFacts check_764739cdae21_8 e :=
  conflict_iff check_764739cdae21_8 e
example : tests check_764739cdae21_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第二十七条（节选）　禁止任何单位和个人收购无来源合法证明的电信设施。
直接禁止行为
-/
def check_9cae984094d0_27 : Rule := ⟨.direct, "", "", "任何单位和个人收购无来源合法证明的电信设施"⟩
theorem rule_9cae984094d0_27 (e : Evidence) :
    review check_9cae984094d0_27 e = .conflict ↔ conflictFacts check_9cae984094d0_27 e :=
  conflict_iff check_9cae984094d0_27 e
example : tests check_9cae984094d0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第十一条（节选）　禁止国家工作人员以投资、入股等方式从事或者参与矿产资源的勘查、开采经营活动。
直接禁止行为
-/
def check_06c0be1e6aae_11 : Rule := ⟨.direct, "", "", "国家工作人员以投资、入股等方式从事或者参与矿产资源的勘查、开采经营活动"⟩
theorem rule_06c0be1e6aae_11 (e : Evidence) :
    review check_06c0be1e6aae_11 e = .conflict ↔ conflictFacts check_06c0be1e6aae_11 e :=
  conflict_iff check_06c0be1e6aae_11 e
example : tests check_06c0be1e6aae_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第五十九条（节选）　禁止采用小混汞碾、小氰化池、小冶炼等严重污染环境的方法生产矿产品。
直接禁止行为
-/
def check_06c0be1e6aae_59 : Rule := ⟨.direct, "", "", "采用小混汞碾、小氰化池、小冶炼等严重污染环境的方法生产矿产品"⟩
theorem rule_06c0be1e6aae_59 (e : Evidence) :
    review check_06c0be1e6aae_59 e = .conflict ↔ conflictFacts check_06c0be1e6aae_59 e :=
  conflict_iff check_06c0be1e6aae_59 e
example : tests check_06c0be1e6aae_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省红十字会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280713c348d6
原文节选
第二十二条（节选）　红十字会财产受法律保护，任何组织和个人不得侵占、截留或者挪用。
直接禁止行为
-/
def check_71b23470f524_22 : Rule := ⟨.direct, "红十字会财产受法律保护，任何组织和个人", "", "侵占、截留或者挪用"⟩
theorem rule_71b23470f524_22 (e : Evidence) :
    review check_71b23470f524_22 e = .conflict ↔ conflictFacts check_71b23470f524_22 e :=
  conflict_iff check_71b23470f524_22 e
example : tests check_71b23470f524_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十一条（节选）　禁止在红树林自然保护区内从事畜禽饲养、水产养殖等活动。
直接禁止行为
-/
def check_81c924884f23_11 : Rule := ⟨.direct, "", "", "在红树林自然保护区内从事畜禽饲养、水产养殖等活动"⟩
theorem rule_81c924884f23_11 (e : Evidence) :
    review check_81c924884f23_11 e = .conflict ↔ conflictFacts check_81c924884f23_11 e :=
  conflict_iff check_81c924884f23_11 e
example : tests check_81c924884f23_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十三条（节选）　严禁开展与红树林湿地保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_81c924884f23_13 : Rule := ⟨.direct, "", "", "开展与红树林湿地保护方向不一致的参观、旅游项目"⟩
theorem rule_81c924884f23_13 (e : Evidence) :
    review check_81c924884f23_13 e = .conflict ↔ conflictFacts check_81c924884f23_13 e :=
  conflict_iff check_81c924884f23_13 e
example : tests check_81c924884f23_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第十八条（节选）　在红树林湿地外围建设的项目，不得损害红树林生态环境。
直接禁止行为
-/
def check_81c924884f23_18 : Rule := ⟨.direct, "在红树林湿地外围建设的项目，", "", "损害红树林生态环境"⟩
theorem rule_81c924884f23_18 (e : Evidence) :
    review check_81c924884f23_18 e = .conflict ↔ conflictFacts check_81c924884f23_18 e :=
  conflict_iff check_81c924884f23_18 e
example : tests check_81c924884f23_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第六条（节选）　相关部门不得另行划分网格。
直接禁止行为
-/
def check_60bfad2c2212_6 : Rule := ⟨.direct, "相关部门", "", "另行划分网格"⟩
theorem rule_60bfad2c2212_6 (e : Evidence) :
    review check_60bfad2c2212_6 e = .conflict ↔ conflictFacts check_60bfad2c2212_6 e :=
  conflict_iff check_60bfad2c2212_6 e
example : tests check_60bfad2c2212_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第十五条（节选）　设立非自然保护区等其他类型保护区域，不得与自然保护区范围交叉重叠。
直接禁止行为
-/
def check_91fccf5c65b4_15 : Rule := ⟨.direct, "设立非自然保护区等其他类型保护区域，", "", "与自然保护区范围交叉重叠"⟩
theorem rule_91fccf5c65b4_15 (e : Evidence) :
    review check_91fccf5c65b4_15 e = .conflict ↔ conflictFacts check_91fccf5c65b4_15 e :=
  conflict_iff check_91fccf5c65b4_15 e
example : tests check_91fccf5c65b4_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十二条（节选）　严禁开设与自然保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_91fccf5c65b4_32 : Rule := ⟨.direct, "", "", "开设与自然保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_91fccf5c65b4_32 (e : Evidence) :
    review check_91fccf5c65b4_32 e = .conflict ↔ conflictFacts check_91fccf5c65b4_32 e :=
  conflict_iff check_91fccf5c65b4_32 e
example : tests check_91fccf5c65b4_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第三十五条（节选）　禁止在自然保护区内新设排污口。
直接禁止行为
-/
def check_91fccf5c65b4_35 : Rule := ⟨.direct, "", "", "在自然保护区内新设排污口"⟩
theorem rule_91fccf5c65b4_35 (e : Evidence) :
    review check_91fccf5c65b4_35 e = .conflict ↔ conflictFacts check_91fccf5c65b4_35 e :=
  conflict_iff check_91fccf5c65b4_35 e
example : tests check_91fccf5c65b4_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第九条（节选）　禁止船舶及相关作业活动在依法划定的海洋自然保护区、海滨风景名胜区、重要渔业海域以及其他需要特别保护的海域排放船舶污染物、压载水和沉积物及其他有害物质。
直接禁止行为
-/
def check_3ea86ae5dc84_9 : Rule := ⟨.direct, "", "", "船舶及相关作业活动在依法划定的海洋自然保护区、海滨风景名胜区、重要渔业海域以及其他需要特别保护的海域排放船舶污染物、压载水和沉积物及其他有害物质"⟩
theorem rule_3ea86ae5dc84_9 (e : Evidence) :
    review check_3ea86ae5dc84_9 e = .conflict ↔ conflictFacts check_3ea86ae5dc84_9 e :=
  conflict_iff check_3ea86ae5dc84_9 e
example : tests check_3ea86ae5dc84_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第二十二条（节选）　禁止船舶在沿海港口水域内使用焚烧炉。
直接禁止行为
-/
def check_3ea86ae5dc84_22 : Rule := ⟨.direct, "", "", "船舶在沿海港口水域内使用焚烧炉"⟩
theorem rule_3ea86ae5dc84_22 (e : Evidence) :
    review check_3ea86ae5dc84_22 e = .conflict ↔ conflictFacts check_3ea86ae5dc84_22 e :=
  conflict_iff check_3ea86ae5dc84_22 e
example : tests check_3ea86ae5dc84_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第三条（节选）　公立医疗机构开展的非急救医疗转运服务不得占用院前医疗急救资源。
直接禁止行为
-/
def check_8e86b1c274aa_3 : Rule := ⟨.direct, "公立医疗机构开展的非急救医疗转运服务", "", "占用院前医疗急救资源"⟩
theorem rule_8e86b1c274aa_3 (e : Evidence) :
    review check_8e86b1c274aa_3 e = .conflict ↔ conflictFacts check_8e86b1c274aa_3 e :=
  conflict_iff check_8e86b1c274aa_3 e
example : tests check_8e86b1c274aa_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海南省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802055a4393
原文节选
第十条（节选）　双方协商代表不得相互兼任；
直接禁止行为
-/
def check_c4ae13643224_10 : Rule := ⟨.direct, "双方协商代表", "", "相互兼任"⟩
theorem rule_c4ae13643224_10 (e : Evidence) :
    review check_c4ae13643224_10 e = .conflict ↔ conflictFacts check_c4ae13643224_10 e :=
  conflict_iff check_c4ae13643224_10 e
example : tests check_c4ae13643224_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
