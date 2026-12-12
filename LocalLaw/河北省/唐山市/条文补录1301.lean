import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十条（节选）　严禁违反法定权限、条件、程序和超范围、超数额、超时限对经营主体财产和企业经营者个人财产实施查封、扣押、冻结等强制措施。
直接禁止行为
-/
def check_e0e297951f33_20 : Rule := ⟨.direct, "", "", "违反法定权限、条件、程序和超范围、超数额、超时限对经营主体财产和企业经营者个人财产实施查封、扣押、冻结等强制措施"⟩
theorem rule_e0e297951f33_20 (e : Evidence) :
    review check_e0e297951f33_20 e = .conflict ↔ conflictFacts check_e0e297951f33_20 e :=
  conflict_iff check_e0e297951f33_20 e
example : tests check_e0e297951f33_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第三十五条（节选）　星级饭店、A级景区或者其他等级标准的旅游服务设施不得超越其星级或者等级标准进行宣传。
直接禁止行为
-/
def check_7d91180beef9_35 : Rule := ⟨.direct, "星级饭店、A级景区或者其他等级标准的旅游服务设施", "", "超越其星级或者等级标准进行宣传"⟩
theorem rule_7d91180beef9_35 (e : Evidence) :
    review check_7d91180beef9_35 e = .conflict ↔ conflictFacts check_7d91180beef9_35 e :=
  conflict_iff check_7d91180beef9_35 e
example : tests check_7d91180beef9_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb039a1a935fb
原文节选
第十七条（节选）　社会体育指导员提供服务不得超越证书核定的项目范围。
直接禁止行为
-/
def check_3a09da08384f_17 : Rule := ⟨.direct, "社会体育指导员提供服务", "", "超越证书核定的项目范围"⟩
theorem rule_3a09da08384f_17 (e : Evidence) :
    review check_3a09da08384f_17 e = .conflict ↔ conflictFacts check_3a09da08384f_17 e :=
  conflict_iff check_3a09da08384f_17 e
example : tests check_3a09da08384f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第三十二条（节选）　禁止将狂犬和被狂犬咬伤、咬死的畜禽剥皮、出售、食用；
直接禁止行为
-/
def check_95c68c1d4b17_32 : Rule := ⟨.direct, "", "", "将狂犬和被狂犬咬伤、咬死的畜禽剥皮、出售、食用"⟩
theorem rule_95c68c1d4b17_32 (e : Evidence) :
    review check_95c68c1d4b17_32 e = .conflict ↔ conflictFacts check_95c68c1d4b17_32 e :=
  conflict_iff check_95c68c1d4b17_32 e
example : tests check_95c68c1d4b17_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第八条（节选）　禁止任何单位和个人侵占、哄抢、挪用、私分、损坏、平调农村集体资产。
直接禁止行为
-/
def check_0ddfff664a6d_8 : Rule := ⟨.direct, "", "", "任何单位和个人侵占、哄抢、挪用、私分、损坏、平调农村集体资产"⟩
theorem rule_0ddfff664a6d_8 (e : Evidence) :
    review check_0ddfff664a6d_8 e = .conflict ↔ conflictFacts check_0ddfff664a6d_8 e :=
  conflict_iff check_0ddfff664a6d_8 e
example : tests check_0ddfff664a6d_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第二十六条（节选）　任何企业和个人不得以私人小客车合乘名义从事或者变相从事网约车经营活动。
直接禁止行为
-/
def check_339beb2e424b_26 : Rule := ⟨.direct, "任何企业和个人", "", "以私人小客车合乘名义从事或者变相从事网约车经营活动"⟩
theorem rule_339beb2e424b_26 (e : Evidence) :
    review check_339beb2e424b_26 e = .conflict ↔ conflictFacts check_339beb2e424b_26 e :=
  conflict_iff check_339beb2e424b_26 e
example : tests check_339beb2e424b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第十一条（节选）　城市新建街道的两侧一般不得建实体围墙。
直接禁止行为
-/
def check_5a6112abb562_11 : Rule := ⟨.direct, "城市新建街道的两侧一般", "", "建实体围墙"⟩
theorem rule_5a6112abb562_11 (e : Evidence) :
    review check_5a6112abb562_11 e = .conflict ↔ conflictFacts check_5a6112abb562_11 e :=
  conflict_iff check_5a6112abb562_11 e
example : tests check_5a6112abb562_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024e5b621782
原文节选
第八条（节选）　禁止无证或者超越资质证书规定的业务范围承担市政工程设施的勘察、设计、施工任务。
直接禁止行为
-/
def check_935e61382b9c_8 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的业务范围承担市政工程设施的勘察、设计、施工任务"⟩
theorem rule_935e61382b9c_8 (e : Evidence) :
    review check_935e61382b9c_8 e = .conflict ↔ conflictFacts check_935e61382b9c_8 e :=
  conflict_iff check_935e61382b9c_8 e
example : tests check_935e61382b9c_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第十六条（节选）　禁止歪曲、贬损、否定截瘫疗养院文化遗存。
直接禁止行为
-/
def check_b49eaeb42fd1_16 : Rule := ⟨.direct, "", "", "歪曲、贬损、否定截瘫疗养院文化遗存"⟩
theorem rule_b49eaeb42fd1_16 (e : Evidence) :
    review check_b49eaeb42fd1_16 e = .conflict ↔ conflictFacts check_b49eaeb42fd1_16 e :=
  conflict_iff check_b49eaeb42fd1_16 e
example : tests check_b49eaeb42fd1_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市水利工程管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878b8f03647
原文节选
第十五条（节选）　水利工程安全保护范围内的土地权属不变，使用时不得危害水利工程安全。
直接禁止行为
-/
def check_1e9999bb8be1_15 : Rule := ⟨.direct, "水利工程安全保护范围内的土地权属不变，使用时", "", "危害水利工程安全"⟩
theorem rule_1e9999bb8be1_15 (e : Evidence) :
    review check_1e9999bb8be1_15 e = .conflict ↔ conflictFacts check_1e9999bb8be1_15 e :=
  conflict_iff check_1e9999bb8be1_15 e
example : tests check_1e9999bb8be1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第二十条（节选）　禁止非法设置简易码头和装卸船作业点。
直接禁止行为
-/
def check_931d96bd138a_20 : Rule := ⟨.direct, "", "", "非法设置简易码头和装卸船作业点"⟩
theorem rule_931d96bd138a_20 (e : Evidence) :
    review check_931d96bd138a_20 e = .conflict ↔ conflictFacts check_931d96bd138a_20 e :=
  conflict_iff check_931d96bd138a_20 e
example : tests check_931d96bd138a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第二十八条（节选）　业主代表参加业主大会会议不得委托他人。
直接禁止行为
-/
def check_25c00395baee_28 : Rule := ⟨.direct, "业主代表参加业主大会会议", "", "委托他人"⟩
theorem rule_25c00395baee_28 (e : Evidence) :
    review check_25c00395baee_28 e = .conflict ↔ conflictFacts check_25c00395baee_28 e :=
  conflict_iff check_25c00395baee_28 e
example : tests check_25c00395baee_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第四十八条（节选）　物业服务人不得只收费不服务或者所收取费用与提供的服务质价不符；
直接禁止行为
-/
def check_25c00395baee_48 : Rule := ⟨.direct, "物业服务人", "", "只收费不服务或者所收取费用与提供的服务质价不符"⟩
theorem rule_25c00395baee_48 (e : Evidence) :
    review check_25c00395baee_48 e = .conflict ↔ conflictFacts check_25c00395baee_48 e :=
  conflict_iff check_25c00395baee_48 e
example : tests check_25c00395baee_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第五十四条（节选）　物业服务人不得侵占、挪用公共收益。
直接禁止行为
-/
def check_25c00395baee_54 : Rule := ⟨.direct, "物业服务人", "", "侵占、挪用公共收益"⟩
theorem rule_25c00395baee_54 (e : Evidence) :
    review check_25c00395baee_54 e = .conflict ↔ conflictFacts check_25c00395baee_54 e :=
  conflict_iff check_25c00395baee_54 e
example : tests check_25c00395baee_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第六十八条（节选）　禁止携带电动摩托车、电动自行车及其电池进入电梯轿厢。
直接禁止行为
-/
def check_25c00395baee_68 : Rule := ⟨.direct, "", "", "携带电动摩托车、电动自行车及其电池进入电梯轿厢"⟩
theorem rule_25c00395baee_68 (e : Evidence) :
    review check_25c00395baee_68 e = .conflict ↔ conflictFacts check_25c00395baee_68 e :=
  conflict_iff check_25c00395baee_68 e
example : tests check_25c00395baee_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十条（节选）　生态环境信用评价，不得收取费用。
直接禁止行为
-/
def check_f9474c35c808_10 : Rule := ⟨.direct, "生态环境信用评价，", "", "收取费用"⟩
theorem rule_f9474c35c808_10 (e : Evidence) :
    review check_f9474c35c808_10 e = .conflict ↔ conflictFacts check_f9474c35c808_10 e :=
  conflict_iff check_f9474c35c808_10 e
example : tests check_f9474c35c808_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第十六条（节选）　微咸水淡化不得危害生态环境安全、造成土壤盐碱化。
直接禁止行为
-/
def check_70c5c3eef338_16 : Rule := ⟨.direct, "微咸水淡化", "", "危害生态环境安全、造成土壤盐碱化"⟩
theorem rule_70c5c3eef338_16 (e : Evidence) :
    review check_70c5c3eef338_16 e = .conflict ↔ conflictFacts check_70c5c3eef338_16 e :=
  conflict_iff check_70c5c3eef338_16 e
example : tests check_70c5c3eef338_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
