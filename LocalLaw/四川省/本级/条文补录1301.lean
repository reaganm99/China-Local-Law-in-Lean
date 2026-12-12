import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《四川省《中华人民共和国义务教育法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824981a66dc
原文节选
第五十六条（节选）　学校不得将公用经费用于人员经费、基本建设投资、偿还债务等方面的开支。
直接禁止行为
-/
def check_605d6b3b40ef_56 : Rule := ⟨.direct, "学校", "", "将公用经费用于人员经费、基本建设投资、偿还债务等方面的开支"⟩
theorem rule_605d6b3b40ef_56 (e : Evidence) :
    review check_605d6b3b40ef_56 e = .conflict ↔ conflictFacts check_605d6b3b40ef_56 e :=
  conflict_iff check_605d6b3b40ef_56 e
example : tests check_605d6b3b40ef_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第三十七条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_9dd5f7b353fc_37 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_9dd5f7b353fc_37 (e : Evidence) :
    review check_9dd5f7b353fc_37 e = .conflict ↔ conflictFacts check_9dd5f7b353fc_37 e :=
  conflict_iff check_9dd5f7b353fc_37 e
example : tests check_9dd5f7b353fc_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十六条（节选）　代表候选人及其近亲属不得担任主持人、监票人、计票人。
直接禁止行为
-/
def check_9dd5f7b353fc_46 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "担任主持人、监票人、计票人"⟩
theorem rule_9dd5f7b353fc_46 (e : Evidence) :
    review check_9dd5f7b353fc_46 e = .conflict ↔ conflictFacts check_9dd5f7b353fc_46 e :=
  conflict_iff check_9dd5f7b353fc_46 e
example : tests check_9dd5f7b353fc_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十二条（节选）　任何单位不得挤占乡（镇）国家农业技术推广机构的人员编制。
直接禁止行为
-/
def check_ad07597c7608_12 : Rule := ⟨.direct, "任何单位", "", "挤占乡（镇）国家农业技术推广机构的人员编制"⟩
theorem rule_ad07597c7608_12 (e : Evidence) :
    review check_ad07597c7608_12 e = .conflict ↔ conflictFacts check_ad07597c7608_12 e :=
  conflict_iff check_ad07597c7608_12 e
example : tests check_ad07597c7608_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第十一条（节选）　承包方依法取得的农村土地承包经营权受法律保护，任何组织和个人不得侵犯承包方依法使用承包地、自主组织生产经营、处置产品和取得承包收益的权利。
直接禁止行为
-/
def check_80fe59cdfa5f_11 : Rule := ⟨.direct, "承包方依法取得的农村土地承包经营权受法律保护，任何组织和个人", "", "侵犯承包方依法使用承包地、自主组织生产经营、处置产品和取得承包收益的权利"⟩
theorem rule_80fe59cdfa5f_11 (e : Evidence) :
    review check_80fe59cdfa5f_11 e = .conflict ↔ conflictFacts check_80fe59cdfa5f_11 e :=
  conflict_iff check_80fe59cdfa5f_11 e
example : tests check_80fe59cdfa5f_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农村土地承包法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5b4a552f95
原文节选
第二十四条（节选）　土地承包经营权证或者林权证等证书是承包方享有农村土地承包经营权、林权等权益的法律凭证，任何组织和个人不得擅自扣留、变更、涂改。
擅自行为限制
-/
def check_80fe59cdfa5f_24 : Rule := ⟨.unilateral, "土地承包经营权证或者林权证等证书是承包方享有农村土地承包经营权、林权等权益的法律凭证，任何组织和个人", "擅自", "扣留、变更、涂改"⟩
theorem rule_80fe59cdfa5f_24 (e : Evidence) :
    review check_80fe59cdfa5f_24 e = .conflict ↔ conflictFacts check_80fe59cdfa5f_24 e :=
  conflict_iff check_80fe59cdfa5f_24 e
example : tests check_80fe59cdfa5f_24 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农民专业合作社法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2925a4ca33b1
原文节选
第十四条（节选）　理事长、理事、经理和财务会计人员不得兼任监事。
直接禁止行为
-/
def check_9c84d3cee64d_14 : Rule := ⟨.direct, "理事长、理事、经理和财务会计人员", "", "兼任监事"⟩
theorem rule_9c84d3cee64d_14 (e : Evidence) :
    review check_9c84d3cee64d_14 e = .conflict ↔ conflictFacts check_9c84d3cee64d_14 e :=
  conflict_iff check_9c84d3cee64d_14 e
example : tests check_9c84d3cee64d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第四条（节选）　台湾同胞投资者的投资、投资收益和其他合法权益依法受到保护，任何机关、单位或者个人不得侵占、损害。
直接禁止行为
-/
def check_831bb188b522_4 : Rule := ⟨.direct, "台湾同胞投资者的投资、投资收益和其他合法权益依法受到保护，任何机关、单位或者个人", "", "侵占、损害"⟩
theorem rule_831bb188b522_4 (e : Evidence) :
    review check_831bb188b522_4 e = .conflict ↔ conflictFacts check_831bb188b522_4 e :=
  conflict_iff check_831bb188b522_4 e
example : tests check_831bb188b522_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第九条（节选）　国土空间规划体系之外不得另设其他空间规划。
直接禁止行为
-/
def check_151546df6503_9 : Rule := ⟨.direct, "国土空间规划体系之外", "", "另设其他空间规划"⟩
theorem rule_151546df6503_9 (e : Evidence) :
    review check_151546df6503_9 e = .conflict ↔ conflictFacts check_151546df6503_9 e :=
  conflict_iff check_151546df6503_9 e
example : tests check_151546df6503_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第二十七条（节选）　禁止任何单位和个人闲置、荒芜耕地。
直接禁止行为
-/
def check_151546df6503_27 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜耕地"⟩
theorem rule_151546df6503_27 (e : Evidence) :
    review check_151546df6503_27 e = .conflict ↔ conflictFacts check_151546df6503_27 e :=
  conflict_iff check_151546df6503_27 e
example : tests check_151546df6503_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十六条（节选）　被征地农民社会保障费用主要用于符合条件的被征地农民的养老保险等社会保险缴费补贴，任何组织或者个人不得侵占、挪用或者转借。
直接禁止行为
-/
def check_151546df6503_46 : Rule := ⟨.direct, "被征地农民社会保障费用主要用于符合条件的被征地农民的养老保险等社会保险缴费补贴，任何组织或者个人", "", "侵占、挪用或者转借"⟩
theorem rule_151546df6503_46 (e : Evidence) :
    review check_151546df6503_46 e = .conflict ↔ conflictFacts check_151546df6503_46 e :=
  conflict_iff check_151546df6503_46 e
example : tests check_151546df6503_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第十五条（节选）　在入学、升学、出国留学、授予学位等方面不得对妇女作歧视性的规定。
直接禁止行为
-/
def check_b7a8eaecd83d_15 : Rule := ⟨.direct, "在入学、升学、出国留学、授予学位等方面", "", "对妇女作歧视性的规定"⟩
theorem rule_b7a8eaecd83d_15 (e : Evidence) :
    review check_b7a8eaecd83d_15 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_15 e :=
  conflict_iff check_b7a8eaecd83d_15 e
example : tests check_b7a8eaecd83d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第二十九条（节选）　禁止拐卖、绑架妇女或者收买被拐卖、绑架的妇女。
直接禁止行为
-/
def check_b7a8eaecd83d_29 : Rule := ⟨.direct, "", "", "拐卖、绑架妇女或者收买被拐卖、绑架的妇女"⟩
theorem rule_b7a8eaecd83d_29 (e : Evidence) :
    review check_b7a8eaecd83d_29 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_29 e :=
  conflict_iff check_b7a8eaecd83d_29 e
example : tests check_b7a8eaecd83d_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十条（节选）　禁止卖淫、嫖娼；
直接禁止行为
-/
def check_b7a8eaecd83d_30 : Rule := ⟨.direct, "", "", "卖淫、嫖娼"⟩
theorem rule_b7a8eaecd83d_30 (e : Evidence) :
    review check_b7a8eaecd83d_30 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_30 e :=
  conflict_iff check_b7a8eaecd83d_30 e
example : tests check_b7a8eaecd83d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十一条（节选）　禁止利用健康检查和孕情检查歧视、侮辱妇女。
直接禁止行为
-/
def check_b7a8eaecd83d_31 : Rule := ⟨.direct, "", "", "利用健康检查和孕情检查歧视、侮辱妇女"⟩
theorem rule_b7a8eaecd83d_31 (e : Evidence) :
    review check_b7a8eaecd83d_31 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_31 e :=
  conflict_iff check_b7a8eaecd83d_31 e
example : tests check_b7a8eaecd83d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十三条（节选）　禁止以语言、文字、图像、信息、肢体行为等任何形式对妇女实施性骚扰。
直接禁止行为
-/
def check_b7a8eaecd83d_33 : Rule := ⟨.direct, "", "", "以语言、文字、图像、信息、肢体行为等任何形式对妇女实施性骚扰"⟩
theorem rule_b7a8eaecd83d_33 (e : Evidence) :
    review check_b7a8eaecd83d_33 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_33 e :=
  conflict_iff check_b7a8eaecd83d_33 e
example : tests check_b7a8eaecd83d_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十四条（节选）　任何人不得利用封建迷信或者家族关系干涉妇女婚姻和不生育自由；
直接禁止行为
-/
def check_b7a8eaecd83d_34 : Rule := ⟨.direct, "任何人", "", "利用封建迷信或者家族关系干涉妇女婚姻和不生育自由"⟩
theorem rule_b7a8eaecd83d_34 (e : Evidence) :
    review check_b7a8eaecd83d_34 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_34 e :=
  conflict_iff check_b7a8eaecd83d_34 e
example : tests check_b7a8eaecd83d_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国妇女权益保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884af803cc0
原文节选
第三十九条（节选）　任何人不得干涉离婚妇女或者丧偶妇女处理个人财产或者携带个人财产再婚。
直接禁止行为
-/
def check_b7a8eaecd83d_39 : Rule := ⟨.direct, "任何人", "", "干涉离婚妇女或者丧偶妇女处理个人财产或者携带个人财产再婚"⟩
theorem rule_b7a8eaecd83d_39 (e : Evidence) :
    review check_b7a8eaecd83d_39 e = .conflict ↔ conflictFacts check_b7a8eaecd83d_39 e :=
  conflict_iff check_b7a8eaecd83d_39 e
example : tests check_b7a8eaecd83d_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十五条（节选）　任何单位、部门或者个人、均不得克扣、挪用和拖欠教师工资及国家规定的补贴。
直接禁止行为
-/
def check_76e25cb8a3bc_25 : Rule := ⟨.direct, "任何单位、部门或者个人、均", "", "克扣、挪用和拖欠教师工资及国家规定的补贴"⟩
theorem rule_76e25cb8a3bc_25 (e : Evidence) :
    review check_76e25cb8a3bc_25 e = .conflict ↔ conflictFacts check_76e25cb8a3bc_25 e :=
  conflict_iff check_76e25cb8a3bc_25 e
example : tests check_76e25cb8a3bc_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第四条（节选）　不得将国有博物馆、纪念馆和文物收藏单位作为企业资产经营。
直接禁止行为
-/
def check_3c5f79f45f1b_4 : Rule := ⟨.direct, "", "", "将国有博物馆、纪念馆和文物收藏单位作为企业资产经营"⟩
theorem rule_3c5f79f45f1b_4 (e : Evidence) :
    review check_3c5f79f45f1b_4 e = .conflict ↔ conflictFacts check_3c5f79f45f1b_4 e :=
  conflict_iff check_3c5f79f45f1b_4 e
example : tests check_3c5f79f45f1b_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十六条（节选）　在文物保护单位的保护范围内，严禁存放易燃、易爆、易腐蚀物品。
直接禁止行为
-/
def check_3c5f79f45f1b_16 : Rule := ⟨.direct, "在文物保护单位的保护范围内，", "", "存放易燃、易爆、易腐蚀物品"⟩
theorem rule_3c5f79f45f1b_16 (e : Evidence) :
    review check_3c5f79f45f1b_16 e = .conflict ↔ conflictFacts check_3c5f79f45f1b_16 e :=
  conflict_iff check_3c5f79f45f1b_16 e
example : tests check_3c5f79f45f1b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第九条（节选）　村民委员会主任、副主任与村财会人员之间不得有夫妻关系和直系血亲关系。
直接禁止行为
-/
def check_e485c6895669_9 : Rule := ⟨.direct, "村民委员会主任、副主任与村财会人员之间", "", "有夫妻关系和直系血亲关系"⟩
theorem rule_e485c6895669_9 (e : Evidence) :
    review check_e485c6895669_9 e = .conflict ↔ conflictFacts check_e485c6895669_9 e :=
  conflict_iff check_e485c6895669_9 e
example : tests check_e485c6895669_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第十一条（节选）　印章使用的审批人与印章保管人不得为同一人。
直接禁止行为
-/
def check_e485c6895669_11 : Rule := ⟨.direct, "印章使用的审批人与印章保管人", "", "为同一人"⟩
theorem rule_e485c6895669_11 (e : Evidence) :
    review check_e485c6895669_11 e = .conflict ↔ conflictFacts check_e485c6895669_11 e :=
  conflict_iff check_e485c6895669_11 e
example : tests check_e485c6895669_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第二十八条（节选）　村民委员会成员及其近亲属不得担任村务监督机构成员。
直接禁止行为
-/
def check_e485c6895669_28 : Rule := ⟨.direct, "村民委员会成员及其近亲属", "", "担任村务监督机构成员"⟩
theorem rule_e485c6895669_28 (e : Evidence) :
    review check_e485c6895669_28 e = .conflict ↔ conflictFacts check_e485c6895669_28 e :=
  conflict_iff check_e485c6895669_28 e
example : tests check_e485c6895669_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第二十四条（节选）　禁止任何单位和个人强迫残疾人劳动或者从事街头乞讨等其他活动；
直接禁止行为
-/
def check_37f5db8a9828_24 : Rule := ⟨.direct, "", "", "任何单位和个人强迫残疾人劳动或者从事街头乞讨等其他活动"⟩
theorem rule_37f5db8a9828_24 (e : Evidence) :
    review check_37f5db8a9828_24 e = .conflict ↔ conflictFacts check_37f5db8a9828_24 e :=
  conflict_iff check_37f5db8a9828_24 e
example : tests check_37f5db8a9828_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第三十三条（节选）　残疾人证只限本人使用，禁止伪造、假冒、转借、倒卖等。
直接禁止行为
-/
def check_37f5db8a9828_33 : Rule := ⟨.direct, "残疾人证只限本人使用，", "", "伪造、假冒、转借、倒卖等"⟩
theorem rule_37f5db8a9828_33 (e : Evidence) :
    review check_37f5db8a9828_33 e = .conflict ↔ conflictFacts check_37f5db8a9828_33 e :=
  conflict_iff check_37f5db8a9828_33 e
example : tests check_37f5db8a9828_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四十五条（节选）　禁止任何单位和个人占用。
直接禁止行为
-/
def check_37f5db8a9828_45 : Rule := ⟨.direct, "", "", "任何单位和个人占用"⟩
theorem rule_37f5db8a9828_45 (e : Evidence) :
    review check_37f5db8a9828_45 e = .conflict ↔ conflictFacts check_37f5db8a9828_45 e :=
  conflict_iff check_37f5db8a9828_45 e
example : tests check_37f5db8a9828_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十一条（节选）　其他任何组织或个人不得向社会发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_d23a15aa40df_11 : Rule := ⟨.direct, "其他任何组织或个人", "", "向社会发布公众气象预报和灾害性天气警报"⟩
theorem rule_d23a15aa40df_11 (e : Evidence) :
    review check_d23a15aa40df_11 e = .conflict ↔ conflictFacts check_d23a15aa40df_11 e :=
  conflict_iff check_d23a15aa40df_11 e
example : tests check_d23a15aa40df_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第十六条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_86573cdf3649_16 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_86573cdf3649_16 (e : Evidence) :
    review check_86573cdf3649_16 e = .conflict ↔ conflictFacts check_86573cdf3649_16 e :=
  conflict_iff check_86573cdf3649_16 e
example : tests check_86573cdf3649_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第七条（节选）　禁止在生活饮用水地表水源一级保护区和县级以上人民政府确定的不能从事养殖活动的水域从事养殖业。
直接禁止行为
-/
def check_9fa4ccb2e777_7 : Rule := ⟨.direct, "", "", "在生活饮用水地表水源一级保护区和县级以上人民政府确定的不能从事养殖活动的水域从事养殖业"⟩
theorem rule_9fa4ccb2e777_7 (e : Evidence) :
    review check_9fa4ccb2e777_7 e = .conflict ↔ conflictFacts check_9fa4ccb2e777_7 e :=
  conflict_iff check_9fa4ccb2e777_7 e
example : tests check_9fa4ccb2e777_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十五条（节选）　禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
直接禁止行为
-/
def check_9fa4ccb2e777_25 : Rule := ⟨.direct, "", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_9fa4ccb2e777_25 (e : Evidence) :
    review check_9fa4ccb2e777_25 e = .conflict ↔ conflictFacts check_9fa4ccb2e777_25 e :=
  conflict_iff check_9fa4ccb2e777_25 e
example : tests check_9fa4ccb2e777_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第二十七条（节选）　禁止采捕天然水域中全省有重要经济价值的水生动物卵、苗种、怀卵亲体；
直接禁止行为
-/
def check_9fa4ccb2e777_27 : Rule := ⟨.direct, "", "", "采捕天然水域中全省有重要经济价值的水生动物卵、苗种、怀卵亲体"⟩
theorem rule_9fa4ccb2e777_27 (e : Evidence) :
    review check_9fa4ccb2e777_27 e = .conflict ↔ conflictFacts check_9fa4ccb2e777_27 e :=
  conflict_iff check_9fa4ccb2e777_27 e
example : tests check_9fa4ccb2e777_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第十八条（节选）　禁止经营性采挖天然草皮。
直接禁止行为
-/
def check_ab01a316147c_18 : Rule := ⟨.direct, "", "", "经营性采挖天然草皮"⟩
theorem rule_ab01a316147c_18 (e : Evidence) :
    review check_ab01a316147c_18 e = .conflict ↔ conflictFacts check_ab01a316147c_18 e :=
  conflict_iff check_ab01a316147c_18 e
example : tests check_ab01a316147c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十三条（节选）　禁止生产、销售不符合国家相关标准的电动自行车。
直接禁止行为
-/
def check_89eb25c392be_23 : Rule := ⟨.direct, "", "", "生产、销售不符合国家相关标准的电动自行车"⟩
theorem rule_89eb25c392be_23 (e : Evidence) :
    review check_89eb25c392be_23 e = .conflict ↔ conflictFacts check_89eb25c392be_23 e :=
  conflict_iff check_89eb25c392be_23 e
example : tests check_89eb25c392be_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第二十五条（节选）　任何单位与个人不得擅自改变非机动车质量、制动器、外形尺寸和其他结构构造与特征；
擅自行为限制
-/
def check_89eb25c392be_25 : Rule := ⟨.unilateral, "任何单位与个人", "擅自", "改变非机动车质量、制动器、外形尺寸和其他结构构造与特征"⟩
theorem rule_89eb25c392be_25 (e : Evidence) :
    review check_89eb25c392be_25 e = .conflict ↔ conflictFacts check_89eb25c392be_25 e :=
  conflict_iff check_89eb25c392be_25 e
example : tests check_89eb25c392be_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十三条（节选）　禁止交通技术监控设备的运作与管理实行市场化。
直接禁止行为
-/
def check_89eb25c392be_33 : Rule := ⟨.direct, "", "", "交通技术监控设备的运作与管理实行市场化"⟩
theorem rule_89eb25c392be_33 (e : Evidence) :
    review check_89eb25c392be_33 e = .conflict ↔ conflictFacts check_89eb25c392be_33 e :=
  conflict_iff check_89eb25c392be_33 e
example : tests check_89eb25c392be_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第三十五条（节选）　车辆所有人或者管理人不得要求载货汽车驾驶人超载超限。
直接禁止行为
-/
def check_89eb25c392be_35 : Rule := ⟨.direct, "车辆所有人或者管理人", "", "要求载货汽车驾驶人超载超限"⟩
theorem rule_89eb25c392be_35 (e : Evidence) :
    review check_89eb25c392be_35 e = .conflict ↔ conflictFacts check_89eb25c392be_35 e :=
  conflict_iff check_89eb25c392be_35 e
example : tests check_89eb25c392be_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第十二条（节选）　在沙化土地封禁保护区内，禁止任何破坏植被的活动。
直接禁止行为
-/
def check_5b0557a60770_12 : Rule := ⟨.direct, "在沙化土地封禁保护区内，", "", "任何破坏植被的活动"⟩
theorem rule_5b0557a60770_12 (e : Evidence) :
    review check_5b0557a60770_12 e = .conflict ↔ conflictFacts check_5b0557a60770_12 e :=
  conflict_iff check_5b0557a60770_12 e
example : tests check_5b0557a60770_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第五条（节选）　在河道整治、堤防建设规划保留区内不得兴建与防洪无关的建筑物和其他设施。
直接禁止行为
-/
def check_45377f78dd0a_5 : Rule := ⟨.direct, "在河道整治、堤防建设规划保留区内", "", "兴建与防洪无关的建筑物和其他设施"⟩
theorem rule_45377f78dd0a_5 (e : Evidence) :
    review check_45377f78dd0a_5 e = .conflict ↔ conflictFacts check_45377f78dd0a_5 e :=
  conflict_iff check_45377f78dd0a_5 e
example : tests check_45377f78dd0a_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第八条（节选）　禁止在河道、湖泊管理范围内修建妨碍行洪的围堤、围墙、阻水道路、房屋等建筑物、构筑物或者从事其他影响河势稳定、危害河岸堤防安全、妨碍河道行洪的活动。
直接禁止行为
-/
def check_45377f78dd0a_8 : Rule := ⟨.direct, "", "", "在河道、湖泊管理范围内修建妨碍行洪的围堤、围墙、阻水道路、房屋等建筑物、构筑物或者从事其他影响河势稳定、危害河岸堤防安全、妨碍河道行洪的活动"⟩
theorem rule_45377f78dd0a_8 (e : Evidence) :
    review check_45377f78dd0a_8 e = .conflict ↔ conflictFacts check_45377f78dd0a_8 e :=
  conflict_iff check_45377f78dd0a_8 e
example : tests check_45377f78dd0a_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二十条（节选）　水库、水电站不得擅自在汛期限制水位以上蓄水和任意改变泄洪流量。
擅自行为限制
-/
def check_45377f78dd0a_20 : Rule := ⟨.unilateral, "水库、水电站", "擅自", "在汛期限制水位以上蓄水和任意改变泄洪流量"⟩
theorem rule_45377f78dd0a_20 (e : Evidence) :
    review check_45377f78dd0a_20 e = .conflict ↔ conflictFacts check_45377f78dd0a_20 e :=
  conflict_iff check_45377f78dd0a_20 e
example : tests check_45377f78dd0a_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152fd1e802f6c
原文节选
第十四条（节选）　依法举行的集会、游行、示威，任何人不得以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏。
直接禁止行为
-/
def check_0e2e798f30d7_14 : Rule := ⟨.direct, "依法举行的集会、游行、示威，任何人", "", "以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏"⟩
theorem rule_0e2e798f30d7_14 (e : Evidence) :
    review check_0e2e798f30d7_14 e = .conflict ↔ conflictFacts check_0e2e798f30d7_14 e :=
  conflict_iff check_0e2e798f30d7_14 e
example : tests check_0e2e798f30d7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十四条（节选）　世界遗产保护范围内的原住居民和其他合法权益主体开展的生产经营活动，不得影响世界遗产突出普遍价值。
直接禁止行为
-/
def check_bd567fc22f64_24 : Rule := ⟨.direct, "世界遗产保护范围内的原住居民和其他合法权益主体开展的生产经营活动，", "", "影响世界遗产突出普遍价值"⟩
theorem rule_bd567fc22f64_24 (e : Evidence) :
    review check_bd567fc22f64_24 e = .conflict ↔ conflictFacts check_bd567fc22f64_24 e :=
  conflict_iff check_bd567fc22f64_24 e
example : tests check_bd567fc22f64_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十二条（节选）　生产者、销售者不得生产、销售国家明令淘汰的产品。
直接禁止行为
-/
def check_cbb4cd943c9c_22 : Rule := ⟨.direct, "生产者、销售者", "", "生产、销售国家明令淘汰的产品"⟩
theorem rule_cbb4cd943c9c_22 (e : Evidence) :
    review check_cbb4cd943c9c_22 e = .conflict ↔ conflictFacts check_cbb4cd943c9c_22 e :=
  conflict_iff check_cbb4cd943c9c_22 e
example : tests check_cbb4cd943c9c_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十五条（节选）　销售者不得销售失效、变质的产品。
直接禁止行为
-/
def check_cbb4cd943c9c_25 : Rule := ⟨.direct, "销售者", "", "销售失效、变质的产品"⟩
theorem rule_cbb4cd943c9c_25 (e : Evidence) :
    review check_cbb4cd943c9c_25 e = .conflict ↔ conflictFacts check_cbb4cd943c9c_25 e :=
  conflict_iff check_cbb4cd943c9c_25 e
example : tests check_cbb4cd943c9c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第九条（节选）　代表不得利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人利益。
直接禁止行为
-/
def check_fd90b509d8b8_9 : Rule := ⟨.direct, "代表", "", "利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_fd90b509d8b8_9 (e : Evidence) :
    review check_fd90b509d8b8_9 e = .conflict ↔ conflictFacts check_fd90b509d8b8_9 e :=
  conflict_iff check_fd90b509d8b8_9 e
example : tests check_fd90b509d8b8_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第四条（节选）　在省人民代表大会上未当选的副省长候选人，不得提请本届省人民代表大会常务委员会个别任命为同一职务。
直接禁止行为
-/
def check_18882679a19f_4 : Rule := ⟨.direct, "在省人民代表大会上未当选的副省长候选人，", "", "提请本届省人民代表大会常务委员会个别任命为同一职务"⟩
theorem rule_18882679a19f_4 (e : Evidence) :
    review check_18882679a19f_4 e = .conflict ↔ conflictFacts check_18882679a19f_4 e :=
  conflict_iff check_18882679a19f_4 e
example : tests check_18882679a19f_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第二十三条（节选）　省人民代表大会常务委员会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_18882679a19f_23 : Rule := ⟨.direct, "省人民代表大会常务委员会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_18882679a19f_23 (e : Evidence) :
    review check_18882679a19f_23 e = .conflict ↔ conflictFacts check_18882679a19f_23 e :=
  conflict_iff check_18882679a19f_23 e
example : tests check_18882679a19f_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第九条（节选）　禁止违法收取费用或提取样品。
直接禁止行为
-/
def check_7cfa0f38d60f_9 : Rule := ⟨.direct, "", "", "违法收取费用或提取样品"⟩
theorem rule_7cfa0f38d60f_9 (e : Evidence) :
    review check_7cfa0f38d60f_9 e = .conflict ↔ conflictFacts check_7cfa0f38d60f_9 e :=
  conflict_iff check_7cfa0f38d60f_9 e
example : tests check_7cfa0f38d60f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第十一条（节选）　禁止在法律、法规规定之外要求市场主体提供财力、物力或者人力的摊派行为。
直接禁止行为
-/
def check_09cb5b8524e2_11 : Rule := ⟨.direct, "", "", "在法律、法规规定之外要求市场主体提供财力、物力或者人力的摊派行为"⟩
theorem rule_09cb5b8524e2_11 (e : Evidence) :
    review check_09cb5b8524e2_11 e = .conflict ↔ conflictFacts check_09cb5b8524e2_11 e :=
  conflict_iff check_09cb5b8524e2_11 e
example : tests check_09cb5b8524e2_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三十条（节选）　不得限制企业按照规定自主选择缴纳涉企保证金方式。
直接禁止行为
-/
def check_09cb5b8524e2_30 : Rule := ⟨.direct, "", "", "限制企业按照规定自主选择缴纳涉企保证金方式"⟩
theorem rule_09cb5b8524e2_30 (e : Evidence) :
    review check_09cb5b8524e2_30 e = .conflict ↔ conflictFacts check_09cb5b8524e2_30 e :=
  conflict_iff check_09cb5b8524e2_30 e
example : tests check_09cb5b8524e2_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第四十二条（节选）　清单之外，不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_09cb5b8524e2_42 : Rule := ⟨.direct, "清单之外，", "", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_09cb5b8524e2_42 (e : Evidence) :
    review check_09cb5b8524e2_42 e = .conflict ↔ conflictFacts check_09cb5b8524e2_42 e :=
  conflict_iff check_09cb5b8524e2_42 e
example : tests check_09cb5b8524e2_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十五条（节选）　供销合作社理事、财务人员不得担任本社监事。
直接禁止行为
-/
def check_cb02cc99a150_15 : Rule := ⟨.direct, "供销合作社理事、财务人员", "", "担任本社监事"⟩
theorem rule_cb02cc99a150_15 (e : Evidence) :
    review check_cb02cc99a150_15 e = .conflict ↔ conflictFacts check_cb02cc99a150_15 e :=
  conflict_iff check_cb02cc99a150_15 e
example : tests check_cb02cc99a150_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十八条（节选）　从事科技成果转化的人员不得侵害本单位或者原单位的技术权益。
直接禁止行为
-/
def check_f0cd6d75015f_38 : Rule := ⟨.direct, "从事科技成果转化的人员", "", "侵害本单位或者原单位的技术权益"⟩
theorem rule_f0cd6d75015f_38 (e : Evidence) :
    review check_f0cd6d75015f_38 e = .conflict ↔ conflictFacts check_f0cd6d75015f_38 e :=
  conflict_iff check_f0cd6d75015f_38 e
example : tests check_f0cd6d75015f_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第六十八条（节选）　担任领导职务的科技人员不得利用职权侵占他人科技成果转化收益。
直接禁止行为
-/
def check_f0cd6d75015f_68 : Rule := ⟨.direct, "担任领导职务的科技人员", "", "利用职权侵占他人科技成果转化收益"⟩
theorem rule_f0cd6d75015f_68 (e : Evidence) :
    review check_f0cd6d75015f_68 e = .conflict ↔ conflictFacts check_f0cd6d75015f_68 e :=
  conflict_iff check_f0cd6d75015f_68 e
example : tests check_f0cd6d75015f_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省公共消防设施条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7538e75d1833
原文节选
第十二条（节选）　国土空间规划和消防专项规划确定的公共消防设施用地，不得擅自改变土地使用性质或者挪作他用。
擅自行为限制
-/
def check_bb0f49ef4a59_12 : Rule := ⟨.unilateral, "国土空间规划和消防专项规划确定的公共消防设施用地，", "擅自", "改变土地使用性质或者挪作他用"⟩
theorem rule_bb0f49ef4a59_12 (e : Evidence) :
    review check_bb0f49ef4a59_12 e = .conflict ↔ conflictFacts check_bb0f49ef4a59_12 e :=
  conflict_iff check_bb0f49ef4a59_12 e
example : tests check_bb0f49ef4a59_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第六条（节选）　禁止在耕地、林地、革命烈士墓园、文物保护区、城市公园、风景名胜区、水源保护区和水库周围、河流两岸200米内以及铁路、公路隔离带内建设公墓。
直接禁止行为
-/
def check_1c5f20a953df_6 : Rule := ⟨.direct, "", "", "在耕地、林地、革命烈士墓园、文物保护区、城市公园、风景名胜区、水源保护区和水库周围、河流两岸200米内以及铁路、公路隔离带内建设公墓"⟩
theorem rule_1c5f20a953df_6 (e : Evidence) :
    review check_1c5f20a953df_6 e = .conflict ↔ conflictFacts check_1c5f20a953df_6 e :=
  conflict_iff check_1c5f20a953df_6 e
example : tests check_1c5f20a953df_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十一条（节选）　禁止社会公共墓地另设分墓区。
直接禁止行为
-/
def check_1c5f20a953df_11 : Rule := ⟨.direct, "", "", "社会公共墓地另设分墓区"⟩
theorem rule_1c5f20a953df_11 (e : Evidence) :
    review check_1c5f20a953df_11 e = .conflict ↔ conflictFacts check_1c5f20a953df_11 e :=
  conflict_iff check_1c5f20a953df_11 e
example : tests check_1c5f20a953df_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第十七条（节选）　农村公益性墓地不得向村民以外的其他人员提供墓穴用地。
直接禁止行为
-/
def check_1c5f20a953df_17 : Rule := ⟨.direct, "农村公益性墓地", "", "向村民以外的其他人员提供墓穴用地"⟩
theorem rule_1c5f20a953df_17 (e : Evidence) :
    review check_1c5f20a953df_17 e = .conflict ↔ conflictFacts check_1c5f20a953df_17 e :=
  conflict_iff check_1c5f20a953df_17 e
example : tests check_1c5f20a953df_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164361906ef75bd
原文节选
第二十条（节选）　禁止生产经营假、劣种子。
直接禁止行为
-/
def check_8eec834cef52_20 : Rule := ⟨.direct, "", "", "生产经营假、劣种子"⟩
theorem rule_8eec834cef52_20 (e : Evidence) :
    review check_8eec834cef52_20 e = .conflict ↔ conflictFacts check_8eec834cef52_20 e :=
  conflict_iff check_8eec834cef52_20 e
example : tests check_8eec834cef52_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第五条（节选）　禁止任何单位和个人侵占或者无偿调拨农村机电提灌站的资产。
直接禁止行为
-/
def check_b6471b7a2ca4_5 : Rule := ⟨.direct, "", "", "任何单位和个人侵占或者无偿调拨农村机电提灌站的资产"⟩
theorem rule_b6471b7a2ca4_5 (e : Evidence) :
    review check_b6471b7a2ca4_5 e = .conflict ↔ conflictFacts check_b6471b7a2ca4_5 e :=
  conflict_iff check_b6471b7a2ca4_5 e
example : tests check_b6471b7a2ca4_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三十四条（节选）　禁止任何单位和个人非法出售、收购废旧机电提灌设备及其主要零配件。
直接禁止行为
-/
def check_b6471b7a2ca4_34 : Rule := ⟨.direct, "", "", "任何单位和个人非法出售、收购废旧机电提灌设备及其主要零配件"⟩
theorem rule_b6471b7a2ca4_34 (e : Evidence) :
    review check_b6471b7a2ca4_34 e = .conflict ↔ conflictFacts check_b6471b7a2ca4_34 e :=
  conflict_iff check_b6471b7a2ca4_34 e
example : tests check_b6471b7a2ca4_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第十一条（节选）　以政府资金、捐赠资产举办或者参与举办的医疗机构不得设立为营利性医疗机构。
直接禁止行为
-/
def check_c250768a7f1e_11 : Rule := ⟨.direct, "以政府资金、捐赠资产举办或者参与举办的医疗机构", "", "设立为营利性医疗机构"⟩
theorem rule_c250768a7f1e_11 (e : Evidence) :
    review check_c250768a7f1e_11 e = .conflict ↔ conflictFacts check_c250768a7f1e_11 e :=
  conflict_iff check_c250768a7f1e_11 e
example : tests check_c250768a7f1e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第五十一条（节选）　医疗机构执业场所是提供医疗卫生服务的公共场所，任何组织或者个人不得扰乱其秩序。
直接禁止行为
-/
def check_c250768a7f1e_51 : Rule := ⟨.direct, "医疗机构执业场所是提供医疗卫生服务的公共场所，任何组织或者个人", "", "扰乱其秩序"⟩
theorem rule_c250768a7f1e_51 (e : Evidence) :
    review check_c250768a7f1e_51 e = .conflict ↔ conflictFacts check_c250768a7f1e_51 e :=
  conflict_iff check_c250768a7f1e_51 e
example : tests check_c250768a7f1e_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十条（节选）　禁止倒卖医疗机构挂号凭证。
直接禁止行为
-/
def check_c250768a7f1e_60 : Rule := ⟨.direct, "", "", "倒卖医疗机构挂号凭证"⟩
theorem rule_c250768a7f1e_60 (e : Evidence) :
    review check_c250768a7f1e_60 e = .conflict ↔ conflictFacts check_c250768a7f1e_60 e :=
  conflict_iff check_c250768a7f1e_60 e
example : tests check_c250768a7f1e_60 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128851feb3d0f
原文节选
第五条（节选）　禁止劝募、强行摊派或者变相摊派。
直接禁止行为
-/
def check_98f9dab39c31_5 : Rule := ⟨.direct, "", "", "劝募、强行摊派或者变相摊派"⟩
theorem rule_98f9dab39c31_5 (e : Evidence) :
    review check_98f9dab39c31_5 e = .conflict ↔ conflictFacts check_98f9dab39c31_5 e :=
  conflict_iff check_98f9dab39c31_5 e
example : tests check_98f9dab39c31_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f0576a30669
原文节选
第五条（节选）　国家机关及其工作人员不得支持、包庇不正当竞争行为。
直接禁止行为
-/
def check_4b3d5bda42de_5 : Rule := ⟨.direct, "国家机关及其工作人员", "", "支持、包庇不正当竞争行为"⟩
theorem rule_4b3d5bda42de_5 (e : Evidence) :
    review check_4b3d5bda42de_5 e = .conflict ↔ conflictFacts check_4b3d5bda42de_5 e :=
  conflict_iff check_4b3d5bda42de_5 e
example : tests check_4b3d5bda42de_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二十条（节选）　司法鉴定人不得同时在两个以上司法鉴定机构从事司法鉴定业务。
直接禁止行为
-/
def check_7268988f6dfc_20 : Rule := ⟨.direct, "司法鉴定人", "", "同时在两个以上司法鉴定机构从事司法鉴定业务"⟩
theorem rule_7268988f6dfc_20 (e : Evidence) :
    review check_7268988f6dfc_20 e = .conflict ↔ conflictFacts check_7268988f6dfc_20 e :=
  conflict_iff check_7268988f6dfc_20 e
example : tests check_7268988f6dfc_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第二十五条（节选）　不得要求或者暗示司法鉴定机构、司法鉴定人按其意图或者特定目的提供鉴定意见。
直接禁止行为
-/
def check_7268988f6dfc_25 : Rule := ⟨.direct, "", "", "要求或者暗示司法鉴定机构、司法鉴定人按其意图或者特定目的提供鉴定意见"⟩
theorem rule_7268988f6dfc_25 (e : Evidence) :
    review check_7268988f6dfc_25 e = .conflict ↔ conflictFacts check_7268988f6dfc_25 e :=
  conflict_iff check_7268988f6dfc_25 e
example : tests check_7268988f6dfc_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第三十六条（节选）　司法鉴定人无法定情形不得拒绝出庭。
直接禁止行为
-/
def check_7268988f6dfc_36 : Rule := ⟨.direct, "司法鉴定人无法定情形", "", "拒绝出庭"⟩
theorem rule_7268988f6dfc_36 (e : Evidence) :
    review check_7268988f6dfc_36 e = .conflict ↔ conflictFacts check_7268988f6dfc_36 e :=
  conflict_iff check_7268988f6dfc_36 e
example : tests check_7268988f6dfc_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第四十三条（节选）　司法鉴定机构、司法鉴定人不得以支付回扣或者介绍费、进行虚假宣传、诋毁其他同业机构和人员等不正当手段招揽司法鉴定业务。
直接禁止行为
-/
def check_7268988f6dfc_43 : Rule := ⟨.direct, "司法鉴定机构、司法鉴定人", "", "以支付回扣或者介绍费、进行虚假宣传、诋毁其他同业机构和人员等不正当手段招揽司法鉴定业务"⟩
theorem rule_7268988f6dfc_43 (e : Evidence) :
    review check_7268988f6dfc_43 e = .conflict ↔ conflictFacts check_7268988f6dfc_43 e :=
  conflict_iff check_7268988f6dfc_43 e
example : tests check_7268988f6dfc_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第三十八条（节选）　禁止违法利用、占用嘉陵江流域河湖岸线。
直接禁止行为
-/
def check_2776517efd7d_38 : Rule := ⟨.direct, "", "", "违法利用、占用嘉陵江流域河湖岸线"⟩
theorem rule_2776517efd7d_38 (e : Evidence) :
    review check_2776517efd7d_38 e = .conflict ↔ conflictFacts check_2776517efd7d_38 e :=
  conflict_iff check_2776517efd7d_38 e
example : tests check_2776517efd7d_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第七十一条（节选）　禁止在地下水禁采区取用地下水。
直接禁止行为
-/
def check_2776517efd7d_71 : Rule := ⟨.direct, "", "", "在地下水禁采区取用地下水"⟩
theorem rule_2776517efd7d_71 (e : Evidence) :
    review check_2776517efd7d_71 e = .conflict ↔ conflictFacts check_2776517efd7d_71 e :=
  conflict_iff check_2776517efd7d_71 e
example : tests check_2776517efd7d_71 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第十九条（节选）　禁止向生活垃圾收集设施中投放工业固体废物。
直接禁止行为
-/
def check_4c3f3d7c25e8_19 : Rule := ⟨.direct, "", "", "向生活垃圾收集设施中投放工业固体废物"⟩
theorem rule_4c3f3d7c25e8_19 (e : Evidence) :
    review check_4c3f3d7c25e8_19 e = .conflict ↔ conflictFacts check_4c3f3d7c25e8_19 e :=
  conflict_iff check_4c3f3d7c25e8_19 e
example : tests check_4c3f3d7c25e8_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第四十二条（节选）　禁止无许可证或者不按照许可证的要求从事危险废物收集、贮存、利用、处置的经营活动。
直接禁止行为
-/
def check_4c3f3d7c25e8_42 : Rule := ⟨.direct, "", "", "无许可证或者不按照许可证的要求从事危险废物收集、贮存、利用、处置的经营活动"⟩
theorem rule_4c3f3d7c25e8_42 (e : Evidence) :
    review check_4c3f3d7c25e8_42 e = .conflict ↔ conflictFacts check_4c3f3d7c25e8_42 e :=
  conflict_iff check_4c3f3d7c25e8_42 e
example : tests check_4c3f3d7c25e8_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十二条（节选）　招标代理机构不得从事所代理的招标项目的投标及投标咨询服务。
直接禁止行为
-/
def check_14484e8f536d_12 : Rule := ⟨.direct, "招标代理机构", "", "从事所代理的招标项目的投标及投标咨询服务"⟩
theorem rule_14484e8f536d_12 (e : Evidence) :
    review check_14484e8f536d_12 e = .conflict ↔ conflictFacts check_14484e8f536d_12 e :=
  conflict_iff check_14484e8f536d_12 e
example : tests check_14484e8f536d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十六条（节选）　禁止采取抽签、摇号等方式进行投标资格预审。
直接禁止行为
-/
def check_14484e8f536d_16 : Rule := ⟨.direct, "", "", "采取抽签、摇号等方式进行投标资格预审"⟩
theorem rule_14484e8f536d_16 (e : Evidence) :
    review check_14484e8f536d_16 e = .conflict ↔ conflictFacts check_14484e8f536d_16 e :=
  conflict_iff check_14484e8f536d_16 e
example : tests check_14484e8f536d_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十八条（节选）　禁止以划小标段等方式将项目肢解发包。
直接禁止行为
-/
def check_14484e8f536d_18 : Rule := ⟨.direct, "", "", "以划小标段等方式将项目肢解发包"⟩
theorem rule_14484e8f536d_18 (e : Evidence) :
    review check_14484e8f536d_18 e = .conflict ↔ conflictFacts check_14484e8f536d_18 e :=
  conflict_iff check_14484e8f536d_18 e
example : tests check_14484e8f536d_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第十九条（节选）　行政主管部门不得参与编制、确定标底。
直接禁止行为
-/
def check_14484e8f536d_19 : Rule := ⟨.direct, "行政主管部门", "", "参与编制、确定标底"⟩
theorem rule_14484e8f536d_19 (e : Evidence) :
    review check_14484e8f536d_19 e = .conflict ↔ conflictFacts check_14484e8f536d_19 e :=
  conflict_iff check_14484e8f536d_19 e
example : tests check_14484e8f536d_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第二十一条（节选）　为招标项目提供勘察、设计、咨询服务的单位，不得参加该招标项目的施工、重要设备和材料采购投标。
直接禁止行为
-/
def check_14484e8f536d_21 : Rule := ⟨.direct, "为招标项目提供勘察、设计、咨询服务的单位，", "", "参加该招标项目的施工、重要设备和材料采购投标"⟩
theorem rule_14484e8f536d_21 (e : Evidence) :
    review check_14484e8f536d_21 e = .conflict ↔ conflictFacts check_14484e8f536d_21 e :=
  conflict_iff check_14484e8f536d_21 e
example : tests check_14484e8f536d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十一条（节选）　公共图书馆、档案馆、国有博物馆为地方志编纂工作提供资料，不得收取费用。
直接禁止行为
-/
def check_aae3b2e48026_21 : Rule := ⟨.direct, "公共图书馆、档案馆、国有博物馆为地方志编纂工作提供资料，", "", "收取费用"⟩
theorem rule_aae3b2e48026_21 (e : Evidence) :
    review check_aae3b2e48026_21 e = .conflict ↔ conflictFacts check_aae3b2e48026_21 e :=
  conflict_iff check_aae3b2e48026_21 e
example : tests check_aae3b2e48026_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128738a0e317d
原文节选
第二十四条（节选）　地方志资料所有人或者持有人不得故意提供虚假资料。
直接禁止行为
-/
def check_aae3b2e48026_24 : Rule := ⟨.direct, "地方志资料所有人或者持有人", "", "故意提供虚假资料"⟩
theorem rule_aae3b2e48026_24 (e : Evidence) :
    review check_aae3b2e48026_24 e = .conflict ↔ conflictFacts check_aae3b2e48026_24 e :=
  conflict_iff check_aae3b2e48026_24 e
example : tests check_aae3b2e48026_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第四十四条（节选）　禁止单位和个人在城镇使用高音广播喇叭、音响器材等发出超出国家标准的噪声干扰他人工作、生活。
直接禁止行为
-/
def check_3b3cf57934b0_44 : Rule := ⟨.direct, "", "", "单位和个人在城镇使用高音广播喇叭、音响器材等发出超出国家标准的噪声干扰他人工作、生活"⟩
theorem rule_3b3cf57934b0_44 (e : Evidence) :
    review check_3b3cf57934b0_44 e = .conflict ↔ conflictFacts check_3b3cf57934b0_44 e :=
  conflict_iff check_3b3cf57934b0_44 e
example : tests check_3b3cf57934b0_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第五十五条（节选）　禁止擅自关闭、拆除、迁移或者改变其使用性质和内部结构。
擅自行为限制
-/
def check_3b3cf57934b0_55 : Rule := ⟨.unilateral, "", "擅自", "关闭、拆除、迁移或者改变其使用性质和内部结构"⟩
theorem rule_3b3cf57934b0_55 (e : Evidence) :
    review check_3b3cf57934b0_55 e = .conflict ↔ conflictFacts check_3b3cf57934b0_55 e :=
  conflict_iff check_3b3cf57934b0_55 e
example : tests check_3b3cf57934b0_55 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十九条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立各类开发区和城市新区。
直接禁止行为
-/
def check_8797dac80494_29 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立各类开发区和城市新区"⟩
theorem rule_8797dac80494_29 (e : Evidence) :
    review check_8797dac80494_29 e = .conflict ↔ conflictFacts check_8797dac80494_29 e :=
  conflict_iff check_8797dac80494_29 e
example : tests check_8797dac80494_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十三条（节选）　未确定规划条件的地块，不得出让国有建设用地使用权。
直接禁止行为
-/
def check_8797dac80494_43 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有建设用地使用权"⟩
theorem rule_8797dac80494_43 (e : Evidence) :
    review check_8797dac80494_43 e = .conflict ↔ conflictFacts check_8797dac80494_43 e :=
  conflict_iff check_8797dac80494_43 e
example : tests check_8797dac80494_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第二十八条（节选）　城市供水设施用地和地下管道用地受法律保护，禁止擅自改变用途。
擅自行为限制
-/
def check_c9d1e62c7bd2_28 : Rule := ⟨.unilateral, "城市供水设施用地和地下管道用地受法律保护，", "擅自", "改变用途"⟩
theorem rule_c9d1e62c7bd2_28 (e : Evidence) :
    review check_c9d1e62c7bd2_28 e = .conflict ↔ conflictFacts check_c9d1e62c7bd2_28 e :=
  conflict_iff check_c9d1e62c7bd2_28 e
example : tests check_c9d1e62c7bd2_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十九条（节选）　任何单位和个人，不得改变城市园林绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被。
直接禁止行为
-/
def check_69c6da57150c_29 : Rule := ⟨.direct, "任何单位和个人，", "", "改变城市园林绿化规划用地性质或者破坏绿化规划用地的地形、地貌、水体和植被"⟩
theorem rule_69c6da57150c_29 (e : Evidence) :
    review check_69c6da57150c_29 e = .conflict ↔ conflictFacts check_69c6da57150c_29 e :=
  conflict_iff check_69c6da57150c_29 e
example : tests check_69c6da57150c_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十一条（节选）　任何单位和个人，不得损坏城市树竹花草和园林绿化设施。
直接禁止行为
-/
def check_69c6da57150c_31 : Rule := ⟨.direct, "任何单位和个人，", "", "损坏城市树竹花草和园林绿化设施"⟩
theorem rule_69c6da57150c_31 (e : Evidence) :
    review check_69c6da57150c_31 e = .conflict ↔ conflictFacts check_69c6da57150c_31 e :=
  conflict_iff check_69c6da57150c_31 e
example : tests check_69c6da57150c_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第八条（节选）　不得将选举经费摊派给居民。
直接禁止行为
-/
def check_460ad363fe79_8 : Rule := ⟨.direct, "", "", "将选举经费摊派给居民"⟩
theorem rule_460ad363fe79_8 (e : Evidence) :
    review check_460ad363fe79_8 e = .conflict ↔ conflictFacts check_460ad363fe79_8 e :=
  conflict_iff check_460ad363fe79_8 e
example : tests check_460ad363fe79_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第七条（节选）　禁止任何单位或者个人将污水管与雨水管混接。
直接禁止行为
-/
def check_54a1352e089c_7 : Rule := ⟨.direct, "", "", "任何单位或者个人将污水管与雨水管混接"⟩
theorem rule_54a1352e089c_7 (e : Evidence) :
    review check_54a1352e089c_7 e = .conflict ↔ conflictFacts check_54a1352e089c_7 e :=
  conflict_iff check_54a1352e089c_7 e
example : tests check_54a1352e089c_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第十四条（节选）　在雨水、污水分流地区，不得将污水排入雨水管网。
直接禁止行为
-/
def check_54a1352e089c_14 : Rule := ⟨.direct, "在雨水、污水分流地区，", "", "将污水排入雨水管网"⟩
theorem rule_54a1352e089c_14 (e : Evidence) :
    review check_54a1352e089c_14 e = .conflict ↔ conflictFacts check_54a1352e089c_14 e :=
  conflict_iff check_54a1352e089c_14 e
example : tests check_54a1352e089c_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第三十七条（节选）　禁止中水设施与城镇供水管网连接。
直接禁止行为
-/
def check_54a1352e089c_37 : Rule := ⟨.direct, "", "", "中水设施与城镇供水管网连接"⟩
theorem rule_54a1352e089c_37 (e : Evidence) :
    review check_54a1352e089c_37 e = .conflict ↔ conflictFacts check_54a1352e089c_37 e :=
  conflict_iff check_54a1352e089c_37 e
example : tests check_54a1352e089c_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第四条（节选）　基层法律服务所和基层法律服务工作者依法执业受法律保护，任何组织和个人不得侵害其合法权益。
直接禁止行为
-/
def check_fa60f12b1b44_4 : Rule := ⟨.direct, "基层法律服务所和基层法律服务工作者依法执业受法律保护，任何组织和个人", "", "侵害其合法权益"⟩
theorem rule_fa60f12b1b44_4 (e : Evidence) :
    review check_fa60f12b1b44_4 e = .conflict ↔ conflictFacts check_fa60f12b1b44_4 e :=
  conflict_iff check_fa60f12b1b44_4 e
example : tests check_fa60f12b1b44_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三十五条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_f8489137bad8_35 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_f8489137bad8_35 (e : Evidence) :
    review check_f8489137bad8_35 e = .conflict ↔ conflictFacts check_f8489137bad8_35 e :=
  conflict_iff check_f8489137bad8_35 e
example : tests check_f8489137bad8_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第三十九条（节选）　医院、学校和幼儿园、养老院、交通运输场站等场所内禁止使用高挥发性有机物含量的产品。
直接禁止行为
-/
def check_f8489137bad8_39 : Rule := ⟨.direct, "医院、学校和幼儿园、养老院、交通运输场站等场所内", "", "使用高挥发性有机物含量的产品"⟩
theorem rule_f8489137bad8_39 (e : Evidence) :
    review check_f8489137bad8_39 e = .conflict ↔ conflictFacts check_f8489137bad8_39 e :=
  conflict_iff check_f8489137bad8_39 e
example : tests check_f8489137bad8_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第四十二条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机。
直接禁止行为
-/
def check_f8489137bad8_42 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车船、非道路移动机械及其发动机"⟩
theorem rule_f8489137bad8_42 (e : Evidence) :
    review check_f8489137bad8_42 e = .conflict ↔ conflictFacts check_f8489137bad8_42 e :=
  conflict_iff check_f8489137bad8_42 e
example : tests check_f8489137bad8_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第五十五条（节选）　在城市建成区内从事石材销售、加工的企业和其他生产经营者，不得进行石材露天切割、打磨等作业。
直接禁止行为
-/
def check_f8489137bad8_55 : Rule := ⟨.direct, "在城市建成区内从事石材销售、加工的企业和其他生产经营者，", "", "进行石材露天切割、打磨等作业"⟩
theorem rule_f8489137bad8_55 (e : Evidence) :
    review check_f8489137bad8_55 e = .conflict ↔ conflictFacts check_f8489137bad8_55 e :=
  conflict_iff check_f8489137bad8_55 e
example : tests check_f8489137bad8_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第六十一条（节选）　禁止在人口集中地区露天熏制腊肉、香肠等腌腊制品。
直接禁止行为
-/
def check_f8489137bad8_61 : Rule := ⟨.direct, "", "", "在人口集中地区露天熏制腊肉、香肠等腌腊制品"⟩
theorem rule_f8489137bad8_61 (e : Evidence) :
    review check_f8489137bad8_61 e = .conflict ↔ conflictFacts check_f8489137bad8_61 e :=
  conflict_iff check_f8489137bad8_61 e
example : tests check_f8489137bad8_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第四十条（节选）　公益性项目一般不纳入特许经营范围，不得以特许经营名义将公益性项目整体转让、垄断经营。
直接禁止行为
-/
def check_a918762fe453_40 : Rule := ⟨.direct, "公益性项目一般不纳入特许经营范围，", "", "以特许经营名义将公益性项目整体转让、垄断经营"⟩
theorem rule_a918762fe453_40 (e : Evidence) :
    review check_a918762fe453_40 e = .conflict ↔ conflictFacts check_a918762fe453_40 e :=
  conflict_iff check_a918762fe453_40 e
example : tests check_a918762fe453_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十三条（节选）　禁止对天然林进行商品性采伐。
直接禁止行为
-/
def check_0b15e21c1158_13 : Rule := ⟨.direct, "", "", "对天然林进行商品性采伐"⟩
theorem rule_0b15e21c1158_13 (e : Evidence) :
    review check_0b15e21c1158_13 e = .conflict ↔ conflictFacts check_0b15e21c1158_13 e :=
  conflict_iff check_0b15e21c1158_13 e
example : tests check_0b15e21c1158_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十四条（节选）　禁止毁坏天然林开垦、采石、采砂、采土以及其他毁林行为。
直接禁止行为
-/
def check_0b15e21c1158_14 : Rule := ⟨.direct, "", "", "毁坏天然林开垦、采石、采砂、采土以及其他毁林行为"⟩
theorem rule_0b15e21c1158_14 (e : Evidence) :
    review check_0b15e21c1158_14 e = .conflict ↔ conflictFacts check_0b15e21c1158_14 e :=
  conflict_iff check_0b15e21c1158_14 e
example : tests check_0b15e21c1158_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128456ee604b7
原文节选
第十九条（节选）　禁止擅自移动或损坏天然林保护标牌和封山育林标牌。
擅自行为限制
-/
def check_0b15e21c1158_19 : Rule := ⟨.unilateral, "", "擅自", "移动或损坏天然林保护标牌和封山育林标牌"⟩
theorem rule_0b15e21c1158_19 (e : Evidence) :
    review check_0b15e21c1158_19 e = .conflict ↔ conflictFacts check_0b15e21c1158_19 e :=
  conflict_iff check_0b15e21c1158_19 e
example : tests check_0b15e21c1158_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十一条（节选）　场内运输机动车辆不得超速、超载行驶或者人货混载。
直接禁止行为
-/
def check_57de30009e03_31 : Rule := ⟨.direct, "场内运输机动车辆", "", "超速、超载行驶或者人货混载"⟩
theorem rule_57de30009e03_31 (e : Evidence) :
    review check_57de30009e03_31 e = .conflict ↔ conflictFacts check_57de30009e03_31 e :=
  conflict_iff check_57de30009e03_31 e
example : tests check_57de30009e03_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第五十七条（节选）　不具备相应资质的机构不得从事安全生产中介活动。
直接禁止行为
-/
def check_57de30009e03_57 : Rule := ⟨.direct, "不具备相应资质的机构", "", "从事安全生产中介活动"⟩
theorem rule_57de30009e03_57 (e : Evidence) :
    review check_57de30009e03_57 e = .conflict ↔ conflictFacts check_57de30009e03_57 e :=
  conflict_iff check_57de30009e03_57 e
example : tests check_57de30009e03_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第六十四条（节选）　生产经营单位不得隐瞒、谎报事故和拖延报告事故。
直接禁止行为
-/
def check_57de30009e03_64 : Rule := ⟨.direct, "生产经营单位", "", "隐瞒、谎报事故和拖延报告事故"⟩
theorem rule_57de30009e03_64 (e : Evidence) :
    review check_57de30009e03_64 e = .conflict ↔ conflictFacts check_57de30009e03_64 e :=
  conflict_iff check_57de30009e03_64 e
example : tests check_57de30009e03_64 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所和信教公民的合法权益、正常宗教活动受法律保护，任何组织和个人不得侵犯和干涉。
直接禁止行为
-/
def check_41b71eea06fb_6 : Rule := ⟨.direct, "宗教团体、宗教院校、宗教活动场所和信教公民的合法权益、正常宗教活动受法律保护，任何组织和个人", "", "侵犯和干涉"⟩
theorem rule_41b71eea06fb_6 (e : Evidence) :
    review check_41b71eea06fb_6 e = .conflict ↔ conflictFacts check_41b71eea06fb_6 e :=
  conflict_iff check_41b71eea06fb_6 e
example : tests check_41b71eea06fb_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十五条（节选）　本省宗教院校由全省性宗教团体设立，其他任何组织或者个人不得设立宗教院校。
直接禁止行为
-/
def check_41b71eea06fb_15 : Rule := ⟨.direct, "本省宗教院校由全省性宗教团体设立，其他任何组织或者个人", "", "设立宗教院校"⟩
theorem rule_41b71eea06fb_15 (e : Evidence) :
    review check_41b71eea06fb_15 e = .conflict ↔ conflictFacts check_41b71eea06fb_15 e :=
  conflict_iff check_41b71eea06fb_15 e
example : tests check_41b71eea06fb_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十条（节选）　宗教团体以外的任何组织和个人不得设立宗教活动场所。
直接禁止行为
-/
def check_41b71eea06fb_20 : Rule := ⟨.direct, "宗教团体以外的任何组织和个人", "", "设立宗教活动场所"⟩
theorem rule_41b71eea06fb_20 (e : Evidence) :
    review check_41b71eea06fb_20 e = .conflict ↔ conflictFacts check_41b71eea06fb_20 e :=
  conflict_iff check_41b71eea06fb_20 e
example : tests check_41b71eea06fb_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十八条（节选）　宗教团体、寺观教堂以外的任何组织及个人不得修建大型露天宗教造像。
直接禁止行为
-/
def check_41b71eea06fb_28 : Rule := ⟨.direct, "宗教团体、寺观教堂以外的任何组织及个人", "", "修建大型露天宗教造像"⟩
theorem rule_41b71eea06fb_28 (e : Evidence) :
    review check_41b71eea06fb_28 e = .conflict ↔ conflictFacts check_41b71eea06fb_28 e :=
  conflict_iff check_41b71eea06fb_28 e
example : tests check_41b71eea06fb_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十八条（节选）　禁止在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_41b71eea06fb_48 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_41b71eea06fb_48 (e : Evidence) :
    review check_41b71eea06fb_48 e = .conflict ↔ conflictFacts check_41b71eea06fb_48 e :=
  conflict_iff check_41b71eea06fb_48 e
example : tests check_41b71eea06fb_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第十一条（节选）　不得允许、迫使未成年人结婚或者为未成年人订立婚约。
直接禁止行为
-/
def check_d190300b76ac_11 : Rule := ⟨.direct, "", "", "允许、迫使未成年人结婚或者为未成年人订立婚约"⟩
theorem rule_d190300b76ac_11 (e : Evidence) :
    review check_d190300b76ac_11 e = .conflict ↔ conflictFacts check_d190300b76ac_11 e :=
  conflict_iff check_d190300b76ac_11 e
example : tests check_d190300b76ac_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十三条（节选）　广播电视传输覆盖网受国家法律保护，禁止任何单位和个人侵占、干扰、搭接或破坏。
直接禁止行为
-/
def check_e334d9eded5e_23 : Rule := ⟨.direct, "广播电视传输覆盖网受国家法律保护，", "", "任何单位和个人侵占、干扰、搭接或破坏"⟩
theorem rule_e334d9eded5e_23 (e : Evidence) :
    review check_e334d9eded5e_23 e = .conflict ↔ conflictFacts check_e334d9eded5e_23 e :=
  conflict_iff check_e334d9eded5e_23 e
example : tests check_e334d9eded5e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十七条（节选）　禁止有偿新闻。
直接禁止行为
-/
def check_e334d9eded5e_27 : Rule := ⟨.direct, "", "", "有偿新闻"⟩
theorem rule_e334d9eded5e_27 (e : Evidence) :
    review check_e334d9eded5e_27 e = .conflict ↔ conflictFacts check_e334d9eded5e_27 e :=
  conflict_iff check_e334d9eded5e_27 e
example : tests check_e334d9eded5e_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第二十八条（节选）　电视台、有线广播电视台不得播放无电视剧制作许可证的电视剧。
直接禁止行为
-/
def check_e334d9eded5e_28 : Rule := ⟨.direct, "电视台、有线广播电视台", "", "播放无电视剧制作许可证的电视剧"⟩
theorem rule_e334d9eded5e_28 (e : Evidence) :
    review check_e334d9eded5e_28 e = .conflict ↔ conflictFacts check_e334d9eded5e_28 e :=
  conflict_iff check_e334d9eded5e_28 e
example : tests check_e334d9eded5e_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874981f3282
原文节选
第三十一条（节选）　禁止以新闻报道或调查采访的形式发布广告。
直接禁止行为
-/
def check_e334d9eded5e_31 : Rule := ⟨.direct, "", "", "以新闻报道或调查采访的形式发布广告"⟩
theorem rule_e334d9eded5e_31 (e : Evidence) :
    review check_e334d9eded5e_31 e = .conflict ↔ conflictFacts check_e334d9eded5e_31 e :=
  conflict_iff check_e334d9eded5e_31 e
example : tests check_e334d9eded5e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第五条（节选）　坚持公开、公平、公正的原则，不得损害国家利益、社会公共利益和他人的合法权益。
直接禁止行为
-/
def check_c7d575a98049_5 : Rule := ⟨.direct, "坚持公开、公平、公正的原则，", "", "损害国家利益、社会公共利益和他人的合法权益"⟩
theorem rule_c7d575a98049_5 (e : Evidence) :
    review check_c7d575a98049_5 e = .conflict ↔ conflictFacts check_c7d575a98049_5 e :=
  conflict_iff check_c7d575a98049_5 e
example : tests check_c7d575a98049_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d753bc9071afe
原文节选
第十七条（节选）　政府投资建设的项目，不得要求施工单位垫资。
直接禁止行为
-/
def check_c7d575a98049_17 : Rule := ⟨.direct, "政府投资建设的项目，", "", "要求施工单位垫资"⟩
theorem rule_c7d575a98049_17 (e : Evidence) :
    review check_c7d575a98049_17 e = .conflict ↔ conflictFacts check_c7d575a98049_17 e :=
  conflict_iff check_c7d575a98049_17 e
example : tests check_c7d575a98049_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第十四条（节选）　建设工程勘察、设计单位不得将所承揽的建设工程勘察、设计业务转包或者违法分包。
直接禁止行为
-/
def check_0173abf23bc5_14 : Rule := ⟨.direct, "建设工程勘察、设计单位", "", "将所承揽的建设工程勘察、设计业务转包或者违法分包"⟩
theorem rule_0173abf23bc5_14 (e : Evidence) :
    review check_0173abf23bc5_14 e = .conflict ↔ conflictFacts check_0173abf23bc5_14 e :=
  conflict_iff check_0173abf23bc5_14 e
example : tests check_0173abf23bc5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第十八条（节选）　单位和个人组织的非公益性活动以及有能力通过商业活动获取服务的公益性活动，不得申请志愿服务。
直接禁止行为
-/
def check_1daca8618902_18 : Rule := ⟨.direct, "单位和个人组织的非公益性活动以及有能力通过商业活动获取服务的公益性活动，", "", "申请志愿服务"⟩
theorem rule_1daca8618902_18 (e : Evidence) :
    review check_1daca8618902_18 e = .conflict ↔ conflictFacts check_1daca8618902_18 e :=
  conflict_iff check_1daca8618902_18 e
example : tests check_1daca8618902_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第九条（节选）　自然人的个人信息受法律保护，任何组织、个人不得侵害自然人的个人信息权益。
直接禁止行为
-/
def check_183c35c39f87_9 : Rule := ⟨.direct, "自然人的个人信息受法律保护，任何组织、个人", "", "侵害自然人的个人信息权益"⟩
theorem rule_183c35c39f87_9 (e : Evidence) :
    review check_183c35c39f87_9 e = .conflict ↔ conflictFacts check_183c35c39f87_9 e :=
  conflict_iff check_183c35c39f87_9 e
example : tests check_183c35c39f87_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十七条（节选）　未成年人的父母或者其他监护人不得实施侵犯未成年人身心健康、财产权益的行为或者不依法履行未成年人保护义务的行为。
直接禁止行为
-/
def check_fc14fff78fca_17 : Rule := ⟨.direct, "未成年人的父母或者其他监护人", "", "实施侵犯未成年人身心健康、财产权益的行为或者不依法履行未成年人保护义务的行为"⟩
theorem rule_fc14fff78fca_17 (e : Evidence) :
    review check_fc14fff78fca_17 e = .conflict ↔ conflictFacts check_fc14fff78fca_17 e :=
  conflict_iff check_fc14fff78fca_17 e
example : tests check_fc14fff78fca_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第二十三条（节选）　未成年人的父母或者其他监护人不得放任、唆使、强迫未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害。
直接禁止行为
-/
def check_fc14fff78fca_23 : Rule := ⟨.direct, "未成年人的父母或者其他监护人", "", "放任、唆使、强迫未成年人参与邪教、迷信活动或者接受恐怖主义、分裂主义、极端主义等侵害"⟩
theorem rule_fc14fff78fca_23 (e : Evidence) :
    review check_fc14fff78fca_23 e = .conflict ↔ conflictFacts check_fc14fff78fca_23 e :=
  conflict_iff check_fc14fff78fca_23 e
example : tests check_fc14fff78fca_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第四十一条（节选）　学校与教职员工在未成年女学生经期内不得安排其从事超过生理承受强度的体育运动或者劳动等。
直接禁止行为
-/
def check_fc14fff78fca_41 : Rule := ⟨.direct, "学校与教职员工在未成年女学生经期内", "", "安排其从事超过生理承受强度的体育运动或者劳动等"⟩
theorem rule_fc14fff78fca_41 (e : Evidence) :
    review check_fc14fff78fca_41 e = .conflict ↔ conflictFacts check_fc14fff78fca_41 e :=
  conflict_iff check_fc14fff78fca_41 e
example : tests check_fc14fff78fca_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十三条（节选）　禁止以电脑学校、劳动职业技术培训班、电子阅览室、计算机房、电竞酒店等名义变相向未成年人提供上网服务。
直接禁止行为
-/
def check_fc14fff78fca_63 : Rule := ⟨.direct, "", "", "以电脑学校、劳动职业技术培训班、电子阅览室、计算机房、电竞酒店等名义变相向未成年人提供上网服务"⟩
theorem rule_fc14fff78fca_63 (e : Evidence) :
    review check_fc14fff78fca_63 e = .conflict ↔ conflictFacts check_fc14fff78fca_63 e :=
  conflict_iff check_fc14fff78fca_63 e
example : tests check_fc14fff78fca_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第八条（节选）　不得将选举经费摊派给村民。
直接禁止行为
-/
def check_68b2532774be_8 : Rule := ⟨.direct, "", "", "将选举经费摊派给村民"⟩
theorem rule_68b2532774be_8 (e : Evidence) :
    review check_68b2532774be_8 e = .conflict ↔ conflictFacts check_68b2532774be_8 e :=
  conflict_iff check_68b2532774be_8 e
example : tests check_68b2532774be_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第二十八条（节选）　任何单位和个人不得擅自改装、迁移或者拆除公共供水设施；
擅自行为限制
-/
def check_1bf635de57c3_28 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "改装、迁移或者拆除公共供水设施"⟩
theorem rule_1bf635de57c3_28 (e : Evidence) :
    review check_1bf635de57c3_28 e = .conflict ↔ conflictFacts check_1bf635de57c3_28 e :=
  conflict_iff check_1bf635de57c3_28 e
example : tests check_1bf635de57c3_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十六条（节选）　任何单位和个人均不得擅自更改设计图纸；
擅自行为限制
-/
def check_2ae89507143a_26 : Rule := ⟨.unilateral, "任何单位和个人均", "擅自", "更改设计图纸"⟩
theorem rule_2ae89507143a_26 (e : Evidence) :
    review check_2ae89507143a_26 e = .conflict ↔ conflictFacts check_2ae89507143a_26 e :=
  conflict_iff check_2ae89507143a_26 e
example : tests check_2ae89507143a_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三十条（节选）　凡质量不合格的工程，不得投入使用。
直接禁止行为
-/
def check_2ae89507143a_30 : Rule := ⟨.direct, "凡质量不合格的工程，", "", "投入使用"⟩
theorem rule_2ae89507143a_30 (e : Evidence) :
    review check_2ae89507143a_30 e = .conflict ↔ conflictFacts check_2ae89507143a_30 e :=
  conflict_iff check_2ae89507143a_30 e
example : tests check_2ae89507143a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第十九条（节选）　任何单位和个人不得擅自填堵森林公园的自然水系；
擅自行为限制
-/
def check_ff6dbec764d2_19 : Rule := ⟨.unilateral, "任何单位和个人", "擅自", "填堵森林公园的自然水系"⟩
theorem rule_ff6dbec764d2_19 (e : Evidence) :
    review check_ff6dbec764d2_19 e = .conflict ↔ conflictFacts check_ff6dbec764d2_19 e :=
  conflict_iff check_ff6dbec764d2_19 e
example : tests check_ff6dbec764d2_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第十条（节选）　遗体的运送、防腐、整容、冷藏及火化应由殡仪馆、火葬场、殡葬服务站承办，其他任何单位和个人不得从事经营性的殡葬服务业务。
直接禁止行为
-/
def check_9ebfc8ee6000_10 : Rule := ⟨.direct, "遗体的运送、防腐、整容、冷藏及火化应由殡仪馆、火葬场、殡葬服务站承办，其他任何单位和个人", "", "从事经营性的殡葬服务业务"⟩
theorem rule_9ebfc8ee6000_10 (e : Evidence) :
    review check_9ebfc8ee6000_10 e = .conflict ↔ conflictFacts check_9ebfc8ee6000_10 e :=
  conflict_iff check_9ebfc8ee6000_10 e
example : tests check_9ebfc8ee6000_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十一条（节选）　禁止在文物保护区、风景名胜区、自然保护区、城市公园、饮用水源保护区内和水库周围、河流两岸200米内以及铁路、公路隔离带内建坟墓。
直接禁止行为
-/
def check_9ebfc8ee6000_21 : Rule := ⟨.direct, "", "", "在文物保护区、风景名胜区、自然保护区、城市公园、饮用水源保护区内和水库周围、河流两岸200米内以及铁路、公路隔离带内建坟墓"⟩
theorem rule_9ebfc8ee6000_21 (e : Evidence) :
    review check_9ebfc8ee6000_21 e = .conflict ↔ conflictFacts check_9ebfc8ee6000_21 e :=
  conflict_iff check_9ebfc8ee6000_21 e
example : tests check_9ebfc8ee6000_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十二条（节选）　禁止生产、销售丧葬迷信用品。
直接禁止行为
-/
def check_9ebfc8ee6000_22 : Rule := ⟨.direct, "", "", "生产、销售丧葬迷信用品"⟩
theorem rule_9ebfc8ee6000_22 (e : Evidence) :
    review check_9ebfc8ee6000_22 e = .conflict ↔ conflictFacts check_9ebfc8ee6000_22 e :=
  conflict_iff check_9ebfc8ee6000_22 e
example : tests check_9ebfc8ee6000_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十三条（节选）　禁止从事封建迷信活动。
直接禁止行为
-/
def check_9ebfc8ee6000_23 : Rule := ⟨.direct, "", "", "从事封建迷信活动"⟩
theorem rule_9ebfc8ee6000_23 (e : Evidence) :
    review check_9ebfc8ee6000_23 e = .conflict ↔ conflictFacts check_9ebfc8ee6000_23 e :=
  conflict_iff check_9ebfc8ee6000_23 e
example : tests check_9ebfc8ee6000_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十五条（节选）　其他任何单位和个人不得兴办和经营。
直接禁止行为
-/
def check_9ebfc8ee6000_25 : Rule := ⟨.direct, "其他任何单位和个人", "", "兴办和经营"⟩
theorem rule_9ebfc8ee6000_25 (e : Evidence) :
    review check_9ebfc8ee6000_25 e = .conflict ↔ conflictFacts check_9ebfc8ee6000_25 e :=
  conflict_iff check_9ebfc8ee6000_25 e
example : tests check_9ebfc8ee6000_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十八条（节选）　在民用航空无线电台（站）电磁环境保护区域内不得修建影响民用航空无线电台（站）电磁环境的建筑物、构筑物或者其他设施。
直接禁止行为
-/
def check_1547c0c6a78f_18 : Rule := ⟨.direct, "在民用航空无线电台（站）电磁环境保护区域内", "", "修建影响民用航空无线电台（站）电磁环境的建筑物、构筑物或者其他设施"⟩
theorem rule_1547c0c6a78f_18 (e : Evidence) :
    review check_1547c0c6a78f_18 e = .conflict ↔ conflictFacts check_1547c0c6a78f_18 e :=
  conflict_iff check_1547c0c6a78f_18 e
example : tests check_1547c0c6a78f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十条（节选）　任何单位和个人未经空中交通管制部门批准，不得使用民用航空无线电频率。
须事先取得批准
-/
def check_1547c0c6a78f_20 : Rule := ⟨.prior .approval, "任何单位和个人未经空中交通管制部门批准，", "未经空中交通管制部门批准", "使用民用航空无线电频率"⟩
theorem rule_1547c0c6a78f_20 (e : Evidence) :
    review check_1547c0c6a78f_20 e = .conflict ↔ conflictFacts check_1547c0c6a78f_20 e :=
  conflict_iff check_1547c0c6a78f_20 e
example : tests check_1547c0c6a78f_20 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第二十一条（节选）　任何单位和个人使用的无线电台（站）或其它仪器、装置，不得妨碍民用航空无线电频率的正常使用。
直接禁止行为
-/
def check_1547c0c6a78f_21 : Rule := ⟨.direct, "任何单位和个人使用的无线电台（站）或其它仪器、装置，", "", "妨碍民用航空无线电频率的正常使用"⟩
theorem rule_1547c0c6a78f_21 (e : Evidence) :
    review check_1547c0c6a78f_21 e = .conflict ↔ conflictFacts check_1547c0c6a78f_21 e :=
  conflict_iff check_1547c0c6a78f_21 e
example : tests check_1547c0c6a78f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十二条（节选）　严禁渔业船舶、自用船舶从事营业性运输。
直接禁止行为
-/
def check_034771c40f9d_22 : Rule := ⟨.direct, "", "", "渔业船舶、自用船舶从事营业性运输"⟩
theorem rule_034771c40f9d_22 (e : Evidence) :
    review check_034771c40f9d_22 e = .conflict ↔ conflictFacts check_034771c40f9d_22 e :=
  conflict_iff check_034771c40f9d_22 e
example : tests check_034771c40f9d_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十五条（节选）　航道、港口及其设施受国家保护，任何单位和个人不得侵占、破坏。
直接禁止行为
-/
def check_034771c40f9d_35 : Rule := ⟨.direct, "航道、港口及其设施受国家保护，任何单位和个人", "", "侵占、破坏"⟩
theorem rule_034771c40f9d_35 (e : Evidence) :
    review check_034771c40f9d_35 e = .conflict ↔ conflictFacts check_034771c40f9d_35 e :=
  conflict_iff check_034771c40f9d_35 e
example : tests check_034771c40f9d_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
