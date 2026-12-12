import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江西省三清山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d6426c0b33
原文节选
第十三条（节选）　三清山风景名胜区内的单位、村（居）民和游客不得破坏风景名胜区的景物、水体、林草植被、野生动物和各项设施。
直接禁止行为
-/
def check_ecad950d4b36_13 : Rule := ⟨.direct, "三清山风景名胜区内的单位、村（居）民和游客", "", "破坏风景名胜区的景物、水体、林草植被、野生动物和各项设施"⟩
theorem rule_ecad950d4b36_13 (e : Evidence) :
    review check_ecad950d4b36_13 e = .conflict ↔ conflictFacts check_ecad950d4b36_13 e :=
  conflict_iff check_ecad950d4b36_13 e
example : tests check_ecad950d4b36_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4de32681496
原文节选
第四十条（节选）　管理专利工作的部门及其工作人员不得从事或者参与专利中介服务。
直接禁止行为
-/
def check_a0df11f840b3_40 : Rule := ⟨.direct, "管理专利工作的部门及其工作人员", "", "从事或者参与专利中介服务"⟩
theorem rule_a0df11f840b3_40 (e : Evidence) :
    review check_a0df11f840b3_40 e = .conflict ↔ conflictFacts check_a0df11f840b3_40 e :=
  conflict_iff check_a0df11f840b3_40 e
example : tests check_a0df11f840b3_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十三条（节选）　县级以上人民政府不得因上级财政增加转移支付而减少本级财政对义务教育经费的投入。
直接禁止行为
-/
def check_2df52d3c7884_53 : Rule := ⟨.direct, "县级以上人民政府", "", "因上级财政增加转移支付而减少本级财政对义务教育经费的投入"⟩
theorem rule_2df52d3c7884_53 (e : Evidence) :
    review check_2df52d3c7884_53 e = .conflict ↔ conflictFacts check_2df52d3c7884_53 e :=
  conflict_iff check_2df52d3c7884_53 e
example : tests check_2df52d3c7884_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第三十条（节选）　禁止无证导游和损害游客正当权益的行为。
直接禁止行为
-/
def check_764ab554921e_30 : Rule := ⟨.direct, "", "", "无证导游和损害游客正当权益的行为"⟩
theorem rule_764ab554921e_30 (e : Evidence) :
    review check_764ab554921e_30 e = .conflict ↔ conflictFacts check_764ab554921e_30 e :=
  conflict_iff check_764ab554921e_30 e
example : tests check_764ab554921e_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第七条（节选）　产品质量监督检查不得重复进行。
直接禁止行为
-/
def check_4fa737f7272e_7 : Rule := ⟨.direct, "产品质量监督检查", "", "重复进行"⟩
theorem rule_4fa737f7272e_7 (e : Evidence) :
    review check_4fa737f7272e_7 e = .conflict ↔ conflictFacts check_4fa737f7272e_7 e :=
  conflict_iff check_4fa737f7272e_7 e
example : tests check_4fa737f7272e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十六条（节选）　不得代理、设计、制作、发布伪劣产品的广告。
直接禁止行为
-/
def check_4fa737f7272e_26 : Rule := ⟨.direct, "", "", "代理、设计、制作、发布伪劣产品的广告"⟩
theorem rule_4fa737f7272e_26 (e : Evidence) :
    review check_4fa737f7272e_26 e = .conflict ↔ conflictFacts check_4fa737f7272e_26 e :=
  conflict_iff check_4fa737f7272e_26 e
example : tests check_4fa737f7272e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十一条（节选）　双方协商顾问不得互相兼任。
直接禁止行为
-/
def check_835ef11d152a_11 : Rule := ⟨.direct, "双方协商顾问", "", "互相兼任"⟩
theorem rule_835ef11d152a_11 (e : Evidence) :
    review check_835ef11d152a_11 e = .conflict ↔ conflictFacts check_835ef11d152a_11 e :=
  conflict_iff check_835ef11d152a_11 e
example : tests check_835ef11d152a_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第十三条（节选）　工资集体协商双方无正当理由不得更换本方协商代表。
直接禁止行为
-/
def check_835ef11d152a_13 : Rule := ⟨.direct, "工资集体协商双方无正当理由", "", "更换本方协商代表"⟩
theorem rule_835ef11d152a_13 (e : Evidence) :
    review check_835ef11d152a_13 e = .conflict ↔ conflictFacts check_835ef11d152a_13 e :=
  conflict_iff check_835ef11d152a_13 e
example : tests check_835ef11d152a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第十五条（节选）　禁止生产、销售和使用有毒、有害物质超过国家标准的墙体材料产品。
直接禁止行为
-/
def check_5d2f0703a737_15 : Rule := ⟨.direct, "", "", "生产、销售和使用有毒、有害物质超过国家标准的墙体材料产品"⟩
theorem rule_5d2f0703a737_15 (e : Evidence) :
    review check_5d2f0703a737_15 e = .conflict ↔ conflictFacts check_5d2f0703a737_15 e :=
  conflict_iff check_5d2f0703a737_15 e
example : tests check_5d2f0703a737_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第十七条（节选）　开采者及选冶者不得向非指定的收购单位销售保护性矿种的矿产品。
直接禁止行为
-/
def check_8c0f1066c9fe_17 : Rule := ⟨.direct, "开采者及选冶者", "", "向非指定的收购单位销售保护性矿种的矿产品"⟩
theorem rule_8c0f1066c9fe_17 (e : Evidence) :
    review check_8c0f1066c9fe_17 e = .conflict ↔ conflictFacts check_8c0f1066c9fe_17 e :=
  conflict_iff check_8c0f1066c9fe_17 e
example : tests check_8c0f1066c9fe_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省保护性开采的特定矿种管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9936e7c0833
原文节选
第二十条（节选）　任何单位不得销售或者收购无销售发票和未开具资源税证明的保护性矿种矿产品。
直接禁止行为
-/
def check_8c0f1066c9fe_20 : Rule := ⟨.direct, "任何单位", "", "销售或者收购无销售发票和未开具资源税证明的保护性矿种矿产品"⟩
theorem rule_8c0f1066c9fe_20 (e : Evidence) :
    review check_8c0f1066c9fe_20 e = .conflict ↔ conflictFacts check_8c0f1066c9fe_20 e :=
  conflict_iff check_8c0f1066c9fe_20 e
example : tests check_8c0f1066c9fe_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十三条（节选）　禁止涂改、伪造、租借、转让或者超期使用《超限运输车辆通行证》。
直接禁止行为
-/
def check_ce5dd1c93fb7_33 : Rule := ⟨.direct, "", "", "涂改、伪造、租借、转让或者超期使用《超限运输车辆通行证》"⟩
theorem rule_ce5dd1c93fb7_33 (e : Evidence) :
    review check_ce5dd1c93fb7_33 e = .conflict ↔ conflictFacts check_ce5dd1c93fb7_33 e :=
  conflict_iff check_ce5dd1c93fb7_33 e
example : tests check_ce5dd1c93fb7_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十四条（节选）　所在单位不得因其残疾而予以辞退、解聘或者解除劳动关系。
直接禁止行为
-/
def check_4fc0fa2ae057_24 : Rule := ⟨.direct, "所在单位", "", "因其残疾而予以辞退、解聘或者解除劳动关系"⟩
theorem rule_4fc0fa2ae057_24 (e : Evidence) :
    review check_4fc0fa2ae057_24 e = .conflict ↔ conflictFacts check_4fc0fa2ae057_24 e :=
  conflict_iff check_4fc0fa2ae057_24 e
example : tests check_4fc0fa2ae057_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十三条（节选）　禁止生产、销售国家明令淘汰的农业机械产品或者不符合标准的农业机械产品。
直接禁止行为
-/
def check_da1a1e9ed21e_13 : Rule := ⟨.direct, "", "", "生产、销售国家明令淘汰的农业机械产品或者不符合标准的农业机械产品"⟩
theorem rule_da1a1e9ed21e_13 (e : Evidence) :
    review check_da1a1e9ed21e_13 e = .conflict ↔ conflictFacts check_da1a1e9ed21e_13 e :=
  conflict_iff check_da1a1e9ed21e_13 e
example : tests check_da1a1e9ed21e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十条（节选）　禁止向农业机械所有者、经营者、使用者违法集资、收费。
直接禁止行为
-/
def check_da1a1e9ed21e_20 : Rule := ⟨.direct, "", "", "向农业机械所有者、经营者、使用者违法集资、收费"⟩
theorem rule_da1a1e9ed21e_20 (e : Evidence) :
    review check_da1a1e9ed21e_20 e = .conflict ↔ conflictFacts check_da1a1e9ed21e_20 e :=
  conflict_iff check_da1a1e9ed21e_20 e
example : tests check_da1a1e9ed21e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第三十六条（节选）　禁止向农田和农用水源附近倾倒、弃置、堆存垃圾、固体废弃物或者其他有毒有害物质。
直接禁止行为
-/
def check_9daca2d18a89_36 : Rule := ⟨.direct, "", "", "向农田和农用水源附近倾倒、弃置、堆存垃圾、固体废弃物或者其他有毒有害物质"⟩
theorem rule_9daca2d18a89_36 (e : Evidence) :
    review check_9daca2d18a89_36 e = .conflict ↔ conflictFacts check_9daca2d18a89_36 e :=
  conflict_iff check_9daca2d18a89_36 e
example : tests check_9daca2d18a89_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第十五条（节选）　禁止将涉农的政府公益性服务由无偿变为有偿；
直接禁止行为
-/
def check_56059db365a8_15 : Rule := ⟨.direct, "", "", "将涉农的政府公益性服务由无偿变为有偿"⟩
theorem rule_56059db365a8_15 (e : Evidence) :
    review check_56059db365a8_15 e = .conflict ↔ conflictFacts check_56059db365a8_15 e :=
  conflict_iff check_56059db365a8_15 e
example : tests check_56059db365a8_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十一条（节选）　对村民以家庭承包方式取得的承包土地的，禁止收取任何形式的土地承包费。
直接禁止行为
-/
def check_56059db365a8_21 : Rule := ⟨.direct, "对村民以家庭承包方式取得的承包土地的，", "", "收取任何形式的土地承包费"⟩
theorem rule_56059db365a8_21 (e : Evidence) :
    review check_56059db365a8_21 e = .conflict ↔ conflictFacts check_56059db365a8_21 e :=
  conflict_iff check_56059db365a8_21 e
example : tests check_56059db365a8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第六条（节选）　人力资源和社会保障主管部门实施劳动保障监察，不得收取费用；
直接禁止行为
-/
def check_03cd4416a7de_6 : Rule := ⟨.direct, "人力资源和社会保障主管部门实施劳动保障监察，", "", "收取费用"⟩
theorem rule_03cd4416a7de_6 (e : Evidence) :
    review check_03cd4416a7de_6 e = .conflict ↔ conflictFacts check_03cd4416a7de_6 e :=
  conflict_iff check_03cd4416a7de_6 e
example : tests check_03cd4416a7de_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第五十三条（节选）　医疗机构不得因参加医疗责任保险而提高现有收费标准或者变相增加患者负担。
直接禁止行为
-/
def check_6bc161365c4e_53 : Rule := ⟨.direct, "医疗机构", "", "因参加医疗责任保险而提高现有收费标准或者变相增加患者负担"⟩
theorem rule_6bc161365c4e_53 (e : Evidence) :
    review check_6bc161365c4e_53 e = .conflict ↔ conflictFacts check_6bc161365c4e_53 e :=
  conflict_iff check_6bc161365c4e_53 e
example : tests check_6bc161365c4e_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第六条（节选）　代表参加承办单位组织的有关调研、座谈等活动，不得拉关系、办私事或者变相从事商业活动等。
直接禁止行为
-/
def check_69e05ddb7c53_6 : Rule := ⟨.direct, "代表参加承办单位组织的有关调研、座谈等活动，", "", "拉关系、办私事或者变相从事商业活动等"⟩
theorem rule_69e05ddb7c53_6 (e : Evidence) :
    review check_69e05ddb7c53_6 e = .conflict ↔ conflictFacts check_69e05ddb7c53_6 e :=
  conflict_iff check_69e05ddb7c53_6 e
example : tests check_69e05ddb7c53_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第十条（节选）　代表不得利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人、小团体和特定关系人的利益。
直接禁止行为
-/
def check_69e05ddb7c53_10 : Rule := ⟨.direct, "代表", "", "利用提出建议、批评和意见干涉具体司法案件或者招标投标等经济活动牟取个人、小团体和特定关系人的利益"⟩
theorem rule_69e05ddb7c53_10 (e : Evidence) :
    review check_69e05ddb7c53_10 e = .conflict ↔ conflictFacts check_69e05ddb7c53_10 e :=
  conflict_iff check_69e05ddb7c53_10 e
example : tests check_69e05ddb7c53_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1aaa655215c0b
原文节选
第十二条（节选）　经营者不得擅自使用他人有一定影响的网店名称、应用软件界面、栏目节目名称等标识。
擅自行为限制
-/
def check_d7b7cc1a341d_12 : Rule := ⟨.unilateral, "经营者", "擅自", "使用他人有一定影响的网店名称、应用软件界面、栏目节目名称等标识"⟩
theorem rule_d7b7cc1a341d_12 (e : Evidence) :
    review check_d7b7cc1a341d_12 e = .conflict ↔ conflictFacts check_d7b7cc1a341d_12 e :=
  conflict_iff check_d7b7cc1a341d_12 e
example : tests check_d7b7cc1a341d_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第三条（节选）　禁止任何单位和个人以任何方式窃电。
直接禁止行为
-/
def check_d0bce740ef96_3 : Rule := ⟨.direct, "", "", "任何单位和个人以任何方式窃电"⟩
theorem rule_d0bce740ef96_3 (e : Evidence) :
    review check_d0bce740ef96_3 e = .conflict ↔ conflictFacts check_d0bce740ef96_3 e :=
  conflict_iff check_d0bce740ef96_3 e
example : tests check_d0bce740ef96_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第十七条（节选）　任何单位和个人不得侵占、哄抢、损毁或者非法查封、扣押、冻结、没收个体工商户、私营企业的合法财产；
直接禁止行为
-/
def check_68b5880eb965_17 : Rule := ⟨.direct, "任何单位和个人", "", "侵占、哄抢、损毁或者非法查封、扣押、冻结、没收个体工商户、私营企业的合法财产"⟩
theorem rule_68b5880eb965_17 (e : Evidence) :
    review check_68b5880eb965_17 e = .conflict ↔ conflictFacts check_68b5880eb965_17 e :=
  conflict_iff check_68b5880eb965_17 e
example : tests check_68b5880eb965_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十八条（节选）　任何单位和个人不得强制个体工商户、私营企业入会或者阻止其按规定退会；
直接禁止行为
-/
def check_68b5880eb965_28 : Rule := ⟨.direct, "任何单位和个人", "", "强制个体工商户、私营企业入会或者阻止其按规定退会"⟩
theorem rule_68b5880eb965_28 (e : Evidence) :
    review check_68b5880eb965_28 e = .conflict ↔ conflictFacts check_68b5880eb965_28 e :=
  conflict_iff check_68b5880eb965_28 e
example : tests check_68b5880eb965_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第十五条（节选）　司法鉴定许可证、司法鉴定人执业证不得涂改、出借、出租、转让。
直接禁止行为
-/
def check_f31bf9506cb9_15 : Rule := ⟨.direct, "司法鉴定许可证、司法鉴定人执业证", "", "涂改、出借、出租、转让"⟩
theorem rule_f31bf9506cb9_15 (e : Evidence) :
    review check_f31bf9506cb9_15 e = .conflict ↔ conflictFacts check_f31bf9506cb9_15 e :=
  conflict_iff check_f31bf9506cb9_15 e
example : tests check_f31bf9506cb9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第二十五条（节选）　委托人不得明示或者暗示鉴定机构、鉴定人按照其意图或者特定目的提供鉴定意见。
直接禁止行为
-/
def check_f31bf9506cb9_25 : Rule := ⟨.direct, "委托人", "", "明示或者暗示鉴定机构、鉴定人按照其意图或者特定目的提供鉴定意见"⟩
theorem rule_f31bf9506cb9_25 (e : Evidence) :
    review check_f31bf9506cb9_25 e = .conflict ↔ conflictFacts check_f31bf9506cb9_25 e :=
  conflict_iff check_f31bf9506cb9_25 e
example : tests check_f31bf9506cb9_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第二十四条（节选）　选民证不得涂改或者转借。
直接禁止行为
-/
def check_a29e12877af3_24 : Rule := ⟨.direct, "选民证", "", "涂改或者转借"⟩
theorem rule_a29e12877af3_24 (e : Evidence) :
    review check_a29e12877af3_24 e = .conflict ↔ conflictFacts check_a29e12877af3_24 e :=
  conflict_iff check_a29e12877af3_24 e
example : tests check_a29e12877af3_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十二条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_a29e12877af3_32 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_a29e12877af3_32 (e : Evidence) :
    review check_a29e12877af3_32 e = .conflict ↔ conflictFacts check_a29e12877af3_32 e :=
  conflict_iff check_a29e12877af3_32 e
example : tests check_a29e12877af3_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十五条（节选）　在某一选区落选的代表候选人，在该次选举中不得安排到另一选区再选。
直接禁止行为
-/
def check_a29e12877af3_45 : Rule := ⟨.direct, "在某一选区落选的代表候选人，在该次选举中", "", "安排到另一选区再选"⟩
theorem rule_a29e12877af3_45 (e : Evidence) :
    review check_a29e12877af3_45 e = .conflict ↔ conflictFacts check_a29e12877af3_45 e :=
  conflict_iff check_a29e12877af3_45 e
example : tests check_a29e12877af3_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第二十七条（节选）　在城市总体规划、镇总体规划确定的建设用地范围以外，不得设立城市新区和各类开发区。
直接禁止行为
-/
def check_e1b3cf9d3cad_27 : Rule := ⟨.direct, "在城市总体规划、镇总体规划确定的建设用地范围以外，", "", "设立城市新区和各类开发区"⟩
theorem rule_e1b3cf9d3cad_27 (e : Evidence) :
    review check_e1b3cf9d3cad_27 e = .conflict ↔ conflictFacts check_e1b3cf9d3cad_27 e :=
  conflict_iff check_e1b3cf9d3cad_27 e
example : tests check_e1b3cf9d3cad_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十条（节选）　在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设，不得占用农用地；
直接禁止行为
-/
def check_e1b3cf9d3cad_50 : Rule := ⟨.direct, "在乡、村庄规划区内进行乡镇企业、乡村公共设施和公益事业建设以及农村村民住宅建设，", "", "占用农用地"⟩
theorem rule_e1b3cf9d3cad_50 (e : Evidence) :
    review check_e1b3cf9d3cad_50 e = .conflict ↔ conflictFacts check_e1b3cf9d3cad_50 e :=
  conflict_iff check_e1b3cf9d3cad_50 e
example : tests check_e1b3cf9d3cad_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第十五条（节选）　禁止贮存、加工、制造或者使用产生恶臭气体的物质。
直接禁止行为
-/
def check_22c0a992b1de_15 : Rule := ⟨.direct, "", "", "贮存、加工、制造或者使用产生恶臭气体的物质"⟩
theorem rule_22c0a992b1de_15 (e : Evidence) :
    review check_22c0a992b1de_15 e = .conflict ↔ conflictFacts check_22c0a992b1de_15 e :=
  conflict_iff check_22c0a992b1de_15 e
example : tests check_22c0a992b1de_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第十九条（节选）　在燃气管网和集中供热管网覆盖的区域，不得新建、扩建、改建燃烧煤炭、重油、渣油的供热设施；
直接禁止行为
-/
def check_22c0a992b1de_19 : Rule := ⟨.direct, "在燃气管网和集中供热管网覆盖的区域，", "", "新建、扩建、改建燃烧煤炭、重油、渣油的供热设施"⟩
theorem rule_22c0a992b1de_19 (e : Evidence) :
    review check_22c0a992b1de_19 e = .conflict ↔ conflictFacts check_22c0a992b1de_19 e :=
  conflict_iff check_22c0a992b1de_19 e
example : tests check_22c0a992b1de_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第二十条（节选）　鼓励燃用优质煤炭，禁止进口、销售、燃用不符合质量标准的高硫分、高灰分煤炭。
直接禁止行为
-/
def check_22c0a992b1de_20 : Rule := ⟨.direct, "鼓励燃用优质煤炭，", "", "进口、销售、燃用不符合质量标准的高硫分、高灰分煤炭"⟩
theorem rule_22c0a992b1de_20 (e : Evidence) :
    review check_22c0a992b1de_20 e = .conflict ↔ conflictFacts check_22c0a992b1de_20 e :=
  conflict_iff check_22c0a992b1de_20 e
example : tests check_22c0a992b1de_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十七条（节选）　禁止机动船舶在内河水域焚烧船舶垃圾。
直接禁止行为
-/
def check_22c0a992b1de_37 : Rule := ⟨.direct, "", "", "机动船舶在内河水域焚烧船舶垃圾"⟩
theorem rule_22c0a992b1de_37 (e : Evidence) :
    review check_22c0a992b1de_37 e = .conflict ↔ conflictFacts check_22c0a992b1de_37 e :=
  conflict_iff check_22c0a992b1de_37 e
example : tests check_22c0a992b1de_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第四十三条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_22c0a992b1de_43 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_22c0a992b1de_43 (e : Evidence) :
    review check_22c0a992b1de_43 e = .conflict ↔ conflictFacts check_22c0a992b1de_43 e :=
  conflict_iff check_22c0a992b1de_43 e
example : tests check_22c0a992b1de_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第五十四条（节选）　禁止无排污许可证或者不按照排污许可证的规定排放大气污染物。
直接禁止行为
-/
def check_22c0a992b1de_54 : Rule := ⟨.direct, "", "", "无排污许可证或者不按照排污许可证的规定排放大气污染物"⟩
theorem rule_22c0a992b1de_54 (e : Evidence) :
    review check_22c0a992b1de_54 e = .conflict ↔ conflictFacts check_22c0a992b1de_54 e :=
  conflict_iff check_22c0a992b1de_54 e
example : tests check_22c0a992b1de_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十条（节选）　非宗教团体、非宗教活动场所不得接受或者变相接受布施、乜帖、奉献或者其他宗教性的捐献。
直接禁止行为
-/
def check_6d7e5fd787dc_30 : Rule := ⟨.direct, "非宗教团体、非宗教活动场所", "", "接受或者变相接受布施、乜帖、奉献或者其他宗教性的捐献"⟩
theorem rule_6d7e5fd787dc_30 (e : Evidence) :
    review check_6d7e5fd787dc_30 e = .conflict ↔ conflictFacts check_6d7e5fd787dc_30 e :=
  conflict_iff check_6d7e5fd787dc_30 e
example : tests check_6d7e5fd787dc_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第二十六条（节选）　出纳人员不得兼任稽核、会计档案保管和收入、支出、费用、债权债务账目的登记工作。
直接禁止行为
-/
def check_306f0468118d_26 : Rule := ⟨.direct, "出纳人员", "", "兼任稽核、会计档案保管和收入、支出、费用、债权债务账目的登记工作"⟩
theorem rule_306f0468118d_26 (e : Evidence) :
    review check_306f0468118d_26 e = .conflict ↔ conflictFacts check_306f0468118d_26 e :=
  conflict_iff check_306f0468118d_26 e
example : tests check_306f0468118d_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第三十条（节选）　总会计师、会计机构负责人(会计主管人员)的配偶、直系血亲和三代以内旁系血亲及近姻亲不得担任本单位的出纳。
直接禁止行为
-/
def check_306f0468118d_30 : Rule := ⟨.direct, "总会计师、会计机构负责人(会计主管人员)的配偶、直系血亲和三代以内旁系血亲及近姻亲", "", "担任本单位的出纳"⟩
theorem rule_306f0468118d_30 (e : Evidence) :
    review check_306f0468118d_30 e = .conflict ↔ conflictFacts check_306f0468118d_30 e :=
  conflict_iff check_306f0468118d_30 e
example : tests check_306f0468118d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第十九条（节选）　家庭成员依法平等享有土地承包经营权，家庭成员在行使土地承包经营权时不得侵害家庭其他成员合法享有土地承包经营的权益。
直接禁止行为
-/
def check_e091b4510f99_19 : Rule := ⟨.direct, "家庭成员依法平等享有土地承包经营权，家庭成员在行使土地承包经营权时", "", "侵害家庭其他成员合法享有土地承包经营的权益"⟩
theorem rule_e091b4510f99_19 (e : Evidence) :
    review check_e091b4510f99_19 e = .conflict ↔ conflictFacts check_e091b4510f99_19 e :=
  conflict_iff check_e091b4510f99_19 e
example : tests check_e091b4510f99_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第四条（节选）　台湾同胞投资者的投资、投资收益以及其他合法权益受法律保护，任何组织和个人不得侵占、损害。
直接禁止行为
-/
def check_287fae14f6aa_4 : Rule := ⟨.direct, "台湾同胞投资者的投资、投资收益以及其他合法权益受法律保护，任何组织和个人", "", "侵占、损害"⟩
theorem rule_287fae14f6aa_4 (e : Evidence) :
    review check_287fae14f6aa_4 e = .conflict ↔ conflictFacts check_287fae14f6aa_4 e :=
  conflict_iff check_287fae14f6aa_4 e
example : tests check_287fae14f6aa_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第十八条（节选）　不得滥用同音字、谐音字篡改成语、词语。
直接禁止行为
-/
def check_5347b250296c_18 : Rule := ⟨.direct, "", "", "滥用同音字、谐音字篡改成语、词语"⟩
theorem rule_5347b250296c_18 (e : Evidence) :
    review check_5347b250296c_18 e = .conflict ↔ conflictFacts check_5347b250296c_18 e :=
  conflict_iff check_5347b250296c_18 e
example : tests check_5347b250296c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十四条（节选）　省、设区的市、县（市）人民政府实施土地储备，不得将取得方式及程序不合规、土地权属不清晰、补偿不到位等的土地入库储备；
直接禁止行为
-/
def check_a99591739121_34 : Rule := ⟨.direct, "省、设区的市、县（市）人民政府实施土地储备，", "", "将取得方式及程序不合规、土地权属不清晰、补偿不到位等的土地入库储备"⟩
theorem rule_a99591739121_34 (e : Evidence) :
    review check_a99591739121_34 e = .conflict ↔ conflictFacts check_a99591739121_34 e :=
  conflict_iff check_a99591739121_34 e
example : tests check_a99591739121_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十九条（节选）　妇女依法享有与男子平等的继承权，任何组织和个人不得以风俗习惯、婚姻状况等为由限制、剥夺妇女依法享有的继承权。
直接禁止行为
-/
def check_59500a935225_39 : Rule := ⟨.direct, "妇女依法享有与男子平等的继承权，任何组织和个人", "", "以风俗习惯、婚姻状况等为由限制、剥夺妇女依法享有的继承权"⟩
theorem rule_59500a935225_39 (e : Evidence) :
    review check_59500a935225_39 e = .conflict ↔ conflictFacts check_59500a935225_39 e :=
  conflict_iff check_59500a935225_39 e
example : tests check_59500a935225_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十五条（节选）　工会不得任意改变设施和活动场所的用途。
直接禁止行为
-/
def check_3d0fd4af6e80_35 : Rule := ⟨.direct, "工会", "", "任意改变设施和活动场所的用途"⟩
theorem rule_3d0fd4af6e80_35 (e : Evidence) :
    review check_3d0fd4af6e80_35 e = .conflict ↔ conflictFacts check_3d0fd4af6e80_35 e :=
  conflict_iff check_3d0fd4af6e80_35 e
example : tests check_3d0fd4af6e80_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十八条（节选）　工会的财产、经费和国家拨给工会使用的不动产，任何组织和个人不得侵占、挪用或者任意调拨。
直接禁止行为
-/
def check_3d0fd4af6e80_38 : Rule := ⟨.direct, "工会的财产、经费和国家拨给工会使用的不动产，任何组织和个人", "", "侵占、挪用或者任意调拨"⟩
theorem rule_3d0fd4af6e80_38 (e : Evidence) :
    review check_3d0fd4af6e80_38 e = .conflict ↔ conflictFacts check_3d0fd4af6e80_38 e :=
  conflict_iff check_3d0fd4af6e80_38 e
example : tests check_3d0fd4af6e80_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第六条（节选）　各级归国华侨联合会和归侨、侨眷依法成立的其他社会团体的合法财产受法律保护，任何组织或者个人不得侵占或者损害。
直接禁止行为
-/
def check_4fac66943432_6 : Rule := ⟨.direct, "各级归国华侨联合会和归侨、侨眷依法成立的其他社会团体的合法财产受法律保护，任何组织或者个人", "", "侵占或者损害"⟩
theorem rule_4fac66943432_6 (e : Evidence) :
    review check_4fac66943432_6 e = .conflict ↔ conflictFacts check_4fac66943432_6 e :=
  conflict_iff check_4fac66943432_6 e
example : tests check_4fac66943432_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第二十一条（节选）　保护归侨、侨眷通信自由，严禁非法开拆、隐匿、撕毁、盗窃归侨、侨眷的邮件。
直接禁止行为
-/
def check_4fac66943432_21 : Rule := ⟨.direct, "保护归侨、侨眷通信自由，", "", "非法开拆、隐匿、撕毁、盗窃归侨、侨眷的邮件"⟩
theorem rule_4fac66943432_21 (e : Evidence) :
    review check_4fac66943432_21 e = .conflict ↔ conflictFacts check_4fac66943432_21 e :=
  conflict_iff check_4fac66943432_21 e
example : tests check_4fac66943432_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第十二条（节选）　公开募捐资格证书不得伪造、变造、出租或者出借。
直接禁止行为
-/
def check_b7594f51f245_12 : Rule := ⟨.direct, "公开募捐资格证书", "", "伪造、变造、出租或者出借"⟩
theorem rule_b7594f51f245_12 (e : Evidence) :
    review check_b7594f51f245_12 e = .conflict ↔ conflictFacts check_b7594f51f245_12 e :=
  conflict_iff check_b7594f51f245_12 e
example : tests check_b7594f51f245_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第五条（节选）　公共资源交易中心及其工作人员不得从事招标代理等影响招标投标公平、公正的活动。
直接禁止行为
-/
def check_db8c38cd5f79_5 : Rule := ⟨.direct, "公共资源交易中心及其工作人员", "", "从事招标代理等影响招标投标公平、公正的活动"⟩
theorem rule_db8c38cd5f79_5 (e : Evidence) :
    review check_db8c38cd5f79_5 e = .conflict ↔ conflictFacts check_db8c38cd5f79_5 e :=
  conflict_iff check_db8c38cd5f79_5 e
example : tests check_db8c38cd5f79_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第十九条（节选）　招标代理机构由招标人确定，任何单位和个人不得以任何方式为招标人指定招标代理机构。
直接禁止行为
-/
def check_db8c38cd5f79_19 : Rule := ⟨.direct, "招标代理机构由招标人确定，任何单位和个人", "", "以任何方式为招标人指定招标代理机构"⟩
theorem rule_db8c38cd5f79_19 (e : Evidence) :
    review check_db8c38cd5f79_19 e = .conflict ↔ conflictFacts check_db8c38cd5f79_19 e :=
  conflict_iff check_db8c38cd5f79_19 e
example : tests check_db8c38cd5f79_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a6847908a2
原文节选
第二十条（节选）　村民委员会成员及其配偶和直系亲属不得担任村务监督机构成员。
直接禁止行为
-/
def check_a76189e16ff2_20 : Rule := ⟨.direct, "村民委员会成员及其配偶和直系亲属", "", "担任村务监督机构成员"⟩
theorem rule_a76189e16ff2_20 (e : Evidence) :
    review check_a76189e16ff2_20 e = .conflict ↔ conflictFacts check_a76189e16ff2_20 e :=
  conflict_iff check_a76189e16ff2_20 e
example : tests check_a76189e16ff2_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第十五条（节选）　气象主管机构所属的气象台站按照职责向社会发布公众气象预报、灾害性天气警报，其他组织和个人不得以任何形式向社会发布。
直接禁止行为
-/
def check_f9cd050fb1b9_15 : Rule := ⟨.direct, "气象主管机构所属的气象台站按照职责向社会发布公众气象预报、灾害性天气警报，其他组织和个人", "", "以任何形式向社会发布"⟩
theorem rule_f9cd050fb1b9_15 (e : Evidence) :
    review check_f9cd050fb1b9_15 e = .conflict ↔ conflictFacts check_f9cd050fb1b9_15 e :=
  conflict_iff check_f9cd050fb1b9_15 e
example : tests check_f9cd050fb1b9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第十九条（节选）　禁止在二十五度以上的陡坡地开垦种植农作物或者全垦造林。
直接禁止行为
-/
def check_9635c3aa9001_19 : Rule := ⟨.direct, "", "", "在二十五度以上的陡坡地开垦种植农作物或者全垦造林"⟩
theorem rule_9635c3aa9001_19 (e : Evidence) :
    review check_9635c3aa9001_19 e = .conflict ↔ conflictFacts check_9635c3aa9001_19 e :=
  conflict_iff check_9635c3aa9001_19 e
example : tests check_9635c3aa9001_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十五条（节选）　经营者不得销售没有商品名称、生产厂厂名、厂址等中文包装标识的商品。
直接禁止行为
-/
def check_35382b1984c0_25 : Rule := ⟨.direct, "经营者", "", "销售没有商品名称、生产厂厂名、厂址等中文包装标识的商品"⟩
theorem rule_35382b1984c0_25 (e : Evidence) :
    review check_35382b1984c0_25 e = .conflict ↔ conflictFacts check_35382b1984c0_25 e :=
  conflict_iff check_35382b1984c0_25 e
example : tests check_35382b1984c0_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十八条（节选）　从事生活美容的经营者不得从事医疗美容服务。
直接禁止行为
-/
def check_35382b1984c0_28 : Rule := ⟨.direct, "从事生活美容的经营者", "", "从事医疗美容服务"⟩
theorem rule_35382b1984c0_28 (e : Evidence) :
    review check_35382b1984c0_28 e = .conflict ↔ conflictFacts check_35382b1984c0_28 e :=
  conflict_iff check_35382b1984c0_28 e
example : tests check_35382b1984c0_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第四条（节选）　禁止任何乱采、滥挖破坏煤炭资源、破坏生态环境的行为。
直接禁止行为
-/
def check_837e4969f6ce_4 : Rule := ⟨.direct, "", "", "任何乱采、滥挖破坏煤炭资源、破坏生态环境的行为"⟩
theorem rule_837e4969f6ce_4 (e : Evidence) :
    review check_837e4969f6ce_4 e = .conflict ↔ conflictFacts check_837e4969f6ce_4 e :=
  conflict_iff check_837e4969f6ce_4 e
example : tests check_837e4969f6ce_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a8d36108cb
原文节选
第二十二条（节选）　从事煤炭运输的车站、港口及其他运输企业不得利用其掌握的运力作为参与煤炭经营、谋取不正当利益的手段。
直接禁止行为
-/
def check_837e4969f6ce_22 : Rule := ⟨.direct, "从事煤炭运输的车站、港口及其他运输企业", "", "利用其掌握的运力作为参与煤炭经营、谋取不正当利益的手段"⟩
theorem rule_837e4969f6ce_22 (e : Evidence) :
    review check_837e4969f6ce_22 e = .conflict ↔ conflictFacts check_837e4969f6ce_22 e :=
  conflict_iff check_837e4969f6ce_22 e
example : tests check_837e4969f6ce_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第六条（节选）　建设单位不得委托无设计或者施工资格的单位承担矿山建设工程的设计和施工。
直接禁止行为
-/
def check_ff68e9000a86_6 : Rule := ⟨.direct, "建设单位", "", "委托无设计或者施工资格的单位承担矿山建设工程的设计和施工"⟩
theorem rule_ff68e9000a86_6 (e : Evidence) :
    review check_ff68e9000a86_6 e = .conflict ↔ conflictFacts check_ff68e9000a86_6 e :=
  conflict_iff check_ff68e9000a86_6 e
example : tests check_ff68e9000a86_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128689441273b
原文节选
第八条（节选）　严禁无证开采。
直接禁止行为
-/
def check_ff68e9000a86_8 : Rule := ⟨.direct, "", "", "无证开采"⟩
theorem rule_ff68e9000a86_8 (e : Evidence) :
    review check_ff68e9000a86_8 e = .conflict ↔ conflictFacts check_ff68e9000a86_8 e :=
  conflict_iff check_ff68e9000a86_8 e
example : tests check_ff68e9000a86_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第三条（节选）　其他任何组织和个人不得滥用红十字标志。
直接禁止行为
-/
def check_161d08e058a3_3 : Rule := ⟨.direct, "其他任何组织和个人", "", "滥用红十字标志"⟩
theorem rule_161d08e058a3_3 (e : Evidence) :
    review check_161d08e058a3_3 e = .conflict ↔ conflictFacts check_161d08e058a3_3 e :=
  conflict_iff check_161d08e058a3_3 e
example : tests check_161d08e058a3_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十五条（节选）　老年人子女或者其他亲属不得以索取、隐匿、扣押老年人合法财产、有关证件或者以威胁、恐吓、刁难等方式干涉老年人离婚、再婚及婚后生活。
直接禁止行为
-/
def check_a0a3e8b3a550_15 : Rule := ⟨.direct, "老年人子女或者其他亲属", "", "以索取、隐匿、扣押老年人合法财产、有关证件或者以威胁、恐吓、刁难等方式干涉老年人离婚、再婚及婚后生活"⟩
theorem rule_a0a3e8b3a550_15 (e : Evidence) :
    review check_a0a3e8b3a550_15 e = .conflict ↔ conflictFacts check_a0a3e8b3a550_15 e :=
  conflict_iff check_a0a3e8b3a550_15 e
example : tests check_a0a3e8b3a550_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第四十九条（节选）　摩托车、低速载货汽车、三轮汽车不得进入高速公路、城市快速路通行。
直接禁止行为
-/
def check_618dfc6ecd17_49 : Rule := ⟨.direct, "摩托车、低速载货汽车、三轮汽车", "", "进入高速公路、城市快速路通行"⟩
theorem rule_618dfc6ecd17_49 (e : Evidence) :
    review check_618dfc6ecd17_49 e = .conflict ↔ conflictFacts check_618dfc6ecd17_49 e :=
  conflict_iff check_618dfc6ecd17_49 e
example : tests check_618dfc6ecd17_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第五十条（节选）　机动车在停车泊位内停放，车身不得超出停车泊位；
直接禁止行为
-/
def check_618dfc6ecd17_50 : Rule := ⟨.direct, "机动车在停车泊位内停放，车身", "", "超出停车泊位"⟩
theorem rule_618dfc6ecd17_50 (e : Evidence) :
    review check_618dfc6ecd17_50 e = .conflict ↔ conflictFacts check_618dfc6ecd17_50 e :=
  conflict_iff check_618dfc6ecd17_50 e
example : tests check_618dfc6ecd17_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f11752d40
原文节选
第二十七条（节选）　禁止单位、个人非法收购、加工、销售重点保护野生动物或者其产品。
直接禁止行为
-/
def check_ef334dbfde52_27 : Rule := ⟨.direct, "", "", "单位、个人非法收购、加工、销售重点保护野生动物或者其产品"⟩
theorem rule_ef334dbfde52_27 (e : Evidence) :
    review check_ef334dbfde52_27 e = .conflict ↔ conflictFacts check_ef334dbfde52_27 e :=
  conflict_iff check_ef334dbfde52_27 e
example : tests check_ef334dbfde52_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第十五条（节选）　小型生猪屠宰点不得为本地市场供应区域范围以外的经营者屠宰生猪、供应生猪产品。
直接禁止行为
-/
def check_8049c53ef6ec_15 : Rule := ⟨.direct, "小型生猪屠宰点", "", "为本地市场供应区域范围以外的经营者屠宰生猪、供应生猪产品"⟩
theorem rule_8049c53ef6ec_15 (e : Evidence) :
    review check_8049c53ef6ec_15 e = .conflict ↔ conflictFacts check_8049c53ef6ec_15 e :=
  conflict_iff check_8049c53ef6ec_15 e
example : tests check_8049c53ef6ec_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第二十七条（节选）　严禁家畜定点屠宰企业以及其他任何单位和个人对家畜、家畜产品注水或者注入其他物质。
直接禁止行为
-/
def check_8049c53ef6ec_27 : Rule := ⟨.direct, "", "", "家畜定点屠宰企业以及其他任何单位和个人对家畜、家畜产品注水或者注入其他物质"⟩
theorem rule_8049c53ef6ec_27 (e : Evidence) :
    review check_8049c53ef6ec_27 e = .conflict ↔ conflictFacts check_8049c53ef6ec_27 e :=
  conflict_iff check_8049c53ef6ec_27 e
example : tests check_8049c53ef6ec_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第五十条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事家畜屠宰管理活动。
直接禁止行为
-/
def check_8049c53ef6ec_50 : Rule := ⟨.direct, "因食品安全犯罪被判处有期徒刑以上刑罚的，终身", "", "从事家畜屠宰管理活动"⟩
theorem rule_8049c53ef6ec_50 (e : Evidence) :
    review check_8049c53ef6ec_50 e = .conflict ↔ conflictFacts check_8049c53ef6ec_50 e :=
  conflict_iff check_8049c53ef6ec_50 e
example : tests check_8049c53ef6ec_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第七条（节选）　民族乡一经建立，不得随意撤销或者合并。
直接禁止行为
-/
def check_6cb481994a2c_7 : Rule := ⟨.direct, "民族乡一经建立，", "", "随意撤销或者合并"⟩
theorem rule_6cb481994a2c_7 (e : Evidence) :
    review check_6cb481994a2c_7 e = .conflict ↔ conflictFacts check_6cb481994a2c_7 e :=
  conflict_iff check_6cb481994a2c_7 e
example : tests check_6cb481994a2c_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第二十二条（节选）　不得以怀孕、产假、哺乳等为由辞退女职工或者单方解除劳动合同。
直接禁止行为
-/
def check_57e3d3b5b0ff_22 : Rule := ⟨.direct, "", "", "以怀孕、产假、哺乳等为由辞退女职工或者单方解除劳动合同"⟩
theorem rule_57e3d3b5b0ff_22 (e : Evidence) :
    review check_57e3d3b5b0ff_22 e = .conflict ↔ conflictFacts check_57e3d3b5b0ff_22 e :=
  conflict_iff check_57e3d3b5b0ff_22 e
example : tests check_57e3d3b5b0ff_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十三条（节选）　在见习期间不得同时享受失业保险待遇。
直接禁止行为
-/
def check_57e3d3b5b0ff_43 : Rule := ⟨.direct, "在见习期间", "", "同时享受失业保险待遇"⟩
theorem rule_57e3d3b5b0ff_43 (e : Evidence) :
    review check_57e3d3b5b0ff_43 e = .conflict ↔ conflictFacts check_57e3d3b5b0ff_43 e :=
  conflict_iff check_57e3d3b5b0ff_43 e
example : tests check_57e3d3b5b0ff_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第四十八条（节选）　经整改仍不合格的，两年内不得为享受政府培训补贴的人员提供就业培训服务。
直接禁止行为
-/
def check_57e3d3b5b0ff_48 : Rule := ⟨.direct, "经整改仍不合格的，两年内", "", "为享受政府培训补贴的人员提供就业培训服务"⟩
theorem rule_57e3d3b5b0ff_48 (e : Evidence) :
    review check_57e3d3b5b0ff_48 e = .conflict ↔ conflictFacts check_57e3d3b5b0ff_48 e :=
  conflict_iff check_57e3d3b5b0ff_48 e
example : tests check_57e3d3b5b0ff_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第十五条（节选）　禁止广播电台、电视台、广播电视站向任何单位、境外机构或者个人出租、转让频道或者播出时段。
直接禁止行为
-/
def check_3c7c0a43d31e_15 : Rule := ⟨.direct, "", "", "广播电台、电视台、广播电视站向任何单位、境外机构或者个人出租、转让频道或者播出时段"⟩
theorem rule_3c7c0a43d31e_15 (e : Evidence) :
    review check_3c7c0a43d31e_15 e = .conflict ↔ conflictFacts check_3c7c0a43d31e_15 e :=
  conflict_iff check_3c7c0a43d31e_15 e
example : tests check_3c7c0a43d31e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十条（节选）　乡、镇设立的广播电视站不得自办电视节目。
直接禁止行为
-/
def check_3c7c0a43d31e_30 : Rule := ⟨.direct, "乡、镇设立的广播电视站", "", "自办电视节目"⟩
theorem rule_3c7c0a43d31e_30 (e : Evidence) :
    review check_3c7c0a43d31e_30 e = .conflict ↔ conflictFacts check_3c7c0a43d31e_30 e :=
  conflict_iff check_3c7c0a43d31e_30 e
example : tests check_3c7c0a43d31e_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d999ff6208ac
原文节选
第三十二条（节选）　禁止广播电台、电视台采播有偿新闻。
直接禁止行为
-/
def check_3c7c0a43d31e_32 : Rule := ⟨.direct, "", "", "广播电台、电视台采播有偿新闻"⟩
theorem rule_3c7c0a43d31e_32 (e : Evidence) :
    review check_3c7c0a43d31e_32 e = .conflict ↔ conflictFacts check_3c7c0a43d31e_32 e :=
  conflict_iff check_3c7c0a43d31e_32 e
example : tests check_3c7c0a43d31e_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第九条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_d543a621503f_9 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_d543a621503f_9 (e : Evidence) :
    review check_d543a621503f_9 e = .conflict ↔ conflictFacts check_d543a621503f_9 e :=
  conflict_iff check_d543a621503f_9 e
example : tests check_d543a621503f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第五条（节选）　在户外广告经营活动中，禁止任何形式的垄断或者不正当竞争行为。
直接禁止行为
-/
def check_c1007b3c4dc5_5 : Rule := ⟨.direct, "在户外广告经营活动中，", "", "任何形式的垄断或者不正当竞争行为"⟩
theorem rule_c1007b3c4dc5_5 (e : Evidence) :
    review check_c1007b3c4dc5_5 e = .conflict ↔ conflictFacts check_c1007b3c4dc5_5 e :=
  conflict_iff check_c1007b3c4dc5_5 e
example : tests check_c1007b3c4dc5_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第十七条（节选）　技术商品广告客户不得以任何形式欺骗用户和新闻单位。
直接禁止行为
-/
def check_36dcc2842532_17 : Rule := ⟨.direct, "技术商品广告客户", "", "以任何形式欺骗用户和新闻单位"⟩
theorem rule_36dcc2842532_17 (e : Evidence) :
    review check_36dcc2842532_17 e = .conflict ↔ conflictFacts check_36dcc2842532_17 e :=
  conflict_iff check_36dcc2842532_17 e
example : tests check_36dcc2842532_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第二十一条（节选）　禁止非法引水、截水和侵占、破坏、污染水源；
直接禁止行为
-/
def check_71cb889bf1d7_21 : Rule := ⟨.direct, "", "", "非法引水、截水和侵占、破坏、污染水源"⟩
theorem rule_71cb889bf1d7_21 (e : Evidence) :
    review check_71cb889bf1d7_21 e = .conflict ↔ conflictFacts check_71cb889bf1d7_21 e :=
  conflict_iff check_71cb889bf1d7_21 e
example : tests check_71cb889bf1d7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第三十七条（节选）　禁止对文物进行破坏性利用。
直接禁止行为
-/
def check_bd47c9e6c64a_37 : Rule := ⟨.direct, "", "", "对文物进行破坏性利用"⟩
theorem rule_bd47c9e6c64a_37 (e : Evidence) :
    review check_bd47c9e6c64a_37 e = .conflict ↔ conflictFacts check_bd47c9e6c64a_37 e :=
  conflict_iff check_bd47c9e6c64a_37 e
example : tests check_bd47c9e6c64a_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二十八条（节选）　维修无线电发射设备，不得改变无线电发射设备型号核准证核定的技术指标。
直接禁止行为
-/
def check_7afb6123e475_28 : Rule := ⟨.direct, "维修无线电发射设备，", "", "改变无线电发射设备型号核准证核定的技术指标"⟩
theorem rule_7afb6123e475_28 (e : Evidence) :
    review check_7afb6123e475_28 e = .conflict ↔ conflictFacts check_7afb6123e475_28 e :=
  conflict_iff check_7afb6123e475_28 e
example : tests check_7afb6123e475_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第十七条（节选）　幼儿园、校外培训机构不得对学龄前未成年人进行小学课程教育。
直接禁止行为
-/
def check_83579ad42747_17 : Rule := ⟨.direct, "幼儿园、校外培训机构", "", "对学龄前未成年人进行小学课程教育"⟩
theorem rule_83579ad42747_17 (e : Evidence) :
    review check_83579ad42747_17 e = .conflict ↔ conflictFacts check_83579ad42747_17 e :=
  conflict_iff check_83579ad42747_17 e
example : tests check_83579ad42747_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十一条（节选）　禁止制造、销售或者进口排气污染物超过国家规定排放标准的机动车。
直接禁止行为
-/
def check_3ba297b75882_11 : Rule := ⟨.direct, "", "", "制造、销售或者进口排气污染物超过国家规定排放标准的机动车"⟩
theorem rule_3ba297b75882_11 (e : Evidence) :
    review check_3ba297b75882_11 e = .conflict ↔ conflictFacts check_3ba297b75882_11 e :=
  conflict_iff check_3ba297b75882_11 e
example : tests check_3ba297b75882_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第十二条（节选）　对环保检验不合格的在省外登记的机动车，县级以上人民政府公安机关交通管理部门不得办理机动车转移登记。
直接禁止行为
-/
def check_3ba297b75882_12 : Rule := ⟨.direct, "对环保检验不合格的在省外登记的机动车，县级以上人民政府公安机关交通管理部门", "", "办理机动车转移登记"⟩
theorem rule_3ba297b75882_12 (e : Evidence) :
    review check_3ba297b75882_12 e = .conflict ↔ conflictFacts check_3ba297b75882_12 e :=
  conflict_iff check_3ba297b75882_12 e
example : tests check_3ba297b75882_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d364ec0a4c
原文节选
第三十三条（节选）　抽测不得影响道路正常通行。
直接禁止行为
-/
def check_3ba297b75882_33 : Rule := ⟨.direct, "抽测", "", "影响道路正常通行"⟩
theorem rule_3ba297b75882_33 (e : Evidence) :
    review check_3ba297b75882_33 e = .conflict ↔ conflictFacts check_3ba297b75882_33 e :=
  conflict_iff check_3ba297b75882_33 e
example : tests check_3ba297b75882_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二十九条（节选）　采用一次性投票选举村民委员会成员的，同一张选票不得选同一候选人或者其他有选举权的村民担任两种以上职务。
直接禁止行为
-/
def check_996a48c15d98_29 : Rule := ⟨.direct, "采用一次性投票选举村民委员会成员的，同一张选票", "", "选同一候选人或者其他有选举权的村民担任两种以上职务"⟩
theorem rule_996a48c15d98_29 (e : Evidence) :
    review check_996a48c15d98_29 e = .conflict ↔ conflictFacts check_996a48c15d98_29 e :=
  conflict_iff check_996a48c15d98_29 e
example : tests check_996a48c15d98_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第二十三条（节选）　禁止无证设计、超越资质等级设计和无设计施工。
直接禁止行为
-/
def check_c1bc5351dba3_23 : Rule := ⟨.direct, "", "", "无证设计、超越资质等级设计和无设计施工"⟩
theorem rule_c1bc5351dba3_23 (e : Evidence) :
    review check_c1bc5351dba3_23 e = .conflict ↔ conflictFacts check_c1bc5351dba3_23 e :=
  conflict_iff check_c1bc5351dba3_23 e
example : tests check_c1bc5351dba3_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第二十四条（节选）　禁止无证施工或者超越资质等级承揽工程。
直接禁止行为
-/
def check_c1bc5351dba3_24 : Rule := ⟨.direct, "", "", "无证施工或者超越资质等级承揽工程"⟩
theorem rule_c1bc5351dba3_24 (e : Evidence) :
    review check_c1bc5351dba3_24 e = .conflict ↔ conflictFacts check_c1bc5351dba3_24 e :=
  conflict_iff check_c1bc5351dba3_24 e
example : tests check_c1bc5351dba3_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128678b672642
原文节选
第三十一条（节选）　村镇规划确定的公共绿地、苗圃、防护林地、专用绿地，不得占用或者改作他用。
直接禁止行为
-/
def check_c1bc5351dba3_31 : Rule := ⟨.direct, "村镇规划确定的公共绿地、苗圃、防护林地、专用绿地，", "", "占用或者改作他用"⟩
theorem rule_c1bc5351dba3_31 (e : Evidence) :
    review check_c1bc5351dba3_31 e = .conflict ↔ conflictFacts check_c1bc5351dba3_31 e :=
  conflict_iff check_c1bc5351dba3_31 e
example : tests check_c1bc5351dba3_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d99b640108b1
原文节选
第二十九条（节选）　禁止伪造、冒用、转让无公害、绿色、有机产品认证和品牌认定的质量标志；
直接禁止行为
-/
def check_cf7acbb8e847_29 : Rule := ⟨.direct, "", "", "伪造、冒用、转让无公害、绿色、有机产品认证和品牌认定的质量标志"⟩
theorem rule_cf7acbb8e847_29 (e : Evidence) :
    review check_cf7acbb8e847_29 e = .conflict ↔ conflictFacts check_cf7acbb8e847_29 e :=
  conflict_iff check_cf7acbb8e847_29 e
example : tests check_cf7acbb8e847_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第三十五条（节选）　县级以上人民政府林业主管部门及其工作人员，不得参与和从事林木种子生产经营活动。
直接禁止行为
-/
def check_061885a49bbc_35 : Rule := ⟨.direct, "县级以上人民政府林业主管部门及其工作人员，", "", "参与和从事林木种子生产经营活动"⟩
theorem rule_061885a49bbc_35 (e : Evidence) :
    review check_061885a49bbc_35 e = .conflict ↔ conflictFacts check_061885a49bbc_35 e :=
  conflict_iff check_061885a49bbc_35 e
example : tests check_061885a49bbc_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176ac4b3fc93719
原文节选
第十八条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_21da0d8f9015_18 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_21da0d8f9015_18 (e : Evidence) :
    review check_21da0d8f9015_18 e = .conflict ↔ conflictFacts check_21da0d8f9015_18 e :=
  conflict_iff check_21da0d8f9015_18 e
example : tests check_21da0d8f9015_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第八条（节选）　新设立的森林公园与风景名胜区、自然保护区不得重合或者交叉。
直接禁止行为
-/
def check_afc61c98027f_8 : Rule := ⟨.direct, "新设立的森林公园与风景名胜区、自然保护区", "", "重合或者交叉"⟩
theorem rule_afc61c98027f_8 (e : Evidence) :
    review check_afc61c98027f_8 e = .conflict ↔ conflictFacts check_afc61c98027f_8 e :=
  conflict_iff check_afc61c98027f_8 e
example : tests check_afc61c98027f_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d702670b3c
原文节选
第三十条（节选）　在森林公园核心景观区和重要景点内，禁止新建、改建坟墓和采挖花草、树根（兜）。
直接禁止行为
-/
def check_afc61c98027f_30 : Rule := ⟨.direct, "在森林公园核心景观区和重要景点内，", "", "新建、改建坟墓和采挖花草、树根（兜）"⟩
theorem rule_afc61c98027f_30 (e : Evidence) :
    review check_afc61c98027f_30 e = .conflict ↔ conflictFacts check_afc61c98027f_30 e :=
  conflict_iff check_afc61c98027f_30 e
example : tests check_afc61c98027f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第九条（节选）　新设立的自然保护区、森林公园、风景名胜区不得重合或者交叉；
直接禁止行为
-/
def check_793c1186639c_9 : Rule := ⟨.direct, "新设立的自然保护区、森林公园、风景名胜区", "", "重合或者交叉"⟩
theorem rule_793c1186639c_9 (e : Evidence) :
    review check_793c1186639c_9 e = .conflict ↔ conflictFacts check_793c1186639c_9 e :=
  conflict_iff check_793c1186639c_9 e
example : tests check_793c1186639c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第三十一条（节选）　封育期间内，禁止在封育区域砍柴、采挖药材、挖取树蔸和其他不利于森林植被恢复的活动。
直接禁止行为
-/
def check_793c1186639c_31 : Rule := ⟨.direct, "封育期间内，", "", "在封育区域砍柴、采挖药材、挖取树蔸和其他不利于森林植被恢复的活动"⟩
theorem rule_793c1186639c_31 (e : Evidence) :
    review check_793c1186639c_31 e = .conflict ↔ conflictFacts check_793c1186639c_31 e :=
  conflict_iff check_793c1186639c_31 e
example : tests check_793c1186639c_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省森林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864bb8f23a9
原文节选
第四十七条（节选）　禁止以伪装、藏匿等方式逃避检查或者拒不接受检查强行运输木材。
直接禁止行为
-/
def check_793c1186639c_47 : Rule := ⟨.direct, "", "", "以伪装、藏匿等方式逃避检查或者拒不接受检查强行运输木材"⟩
theorem rule_793c1186639c_47 (e : Evidence) :
    review check_793c1186639c_47 e = .conflict ↔ conflictFacts check_793c1186639c_47 e :=
  conflict_iff check_793c1186639c_47 e
example : tests check_793c1186639c_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第二十四条（节选）　剩余期限低于转让林种的生长周期或者一个轮伐期的，不得再转让。
直接禁止行为
-/
def check_9b197cccc512_24 : Rule := ⟨.direct, "剩余期限低于转让林种的生长周期或者一个轮伐期的，", "", "再转让"⟩
theorem rule_9b197cccc512_24 (e : Evidence) :
    review check_9b197cccc512_24 e = .conflict ↔ conflictFacts check_9b197cccc512_24 e :=
  conflict_iff check_9b197cccc512_24 e
example : tests check_9b197cccc512_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省植物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9aeb89209b4
原文节选
第二十九条（节选）　禁止经营、使用国家禁用的植物保护技术和产品。
直接禁止行为
-/
def check_57b3eac4a48f_29 : Rule := ⟨.direct, "", "", "经营、使用国家禁用的植物保护技术和产品"⟩
theorem rule_57b3eac4a48f_29 (e : Evidence) :
    review check_57b3eac4a48f_29 e = .conflict ↔ conflictFacts check_57b3eac4a48f_29 e :=
  conflict_iff check_57b3eac4a48f_29 e
example : tests check_57b3eac4a48f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191e53d5046491c
原文节选
第四十一条（节选）　武夷山国家公园内的茶园面积实行总量控制，禁止毁林开垦和新建、扩建茶园。
直接禁止行为
-/
def check_48e7f3ed55fa_41 : Rule := ⟨.direct, "武夷山国家公园内的茶园面积实行总量控制，", "", "毁林开垦和新建、扩建茶园"⟩
theorem rule_48e7f3ed55fa_41 (e : Evidence) :
    review check_48e7f3ed55fa_41 e = .conflict ↔ conflictFacts check_48e7f3ed55fa_41 e :=
  conflict_iff check_48e7f3ed55fa_41 e
example : tests check_48e7f3ed55fa_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第二条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_2d81521eaaf1_2 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_2d81521eaaf1_2 (e : Evidence) :
    review check_2d81521eaaf1_2 e = .conflict ↔ conflictFacts check_2d81521eaaf1_2 e :=
  conflict_iff check_2d81521eaaf1_2 e
example : tests check_2d81521eaaf1_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第三十七条（节选）　禁止强迫残疾人劳动或者胁迫、诱骗残疾人进行恐怖、残忍表演和乞讨。
直接禁止行为
-/
def check_2d81521eaaf1_37 : Rule := ⟨.direct, "", "", "强迫残疾人劳动或者胁迫、诱骗残疾人进行恐怖、残忍表演和乞讨"⟩
theorem rule_2d81521eaaf1_37 (e : Evidence) :
    review check_2d81521eaaf1_37 e = .conflict ↔ conflictFacts check_2d81521eaaf1_37 e :=
  conflict_iff check_2d81521eaaf1_37 e
example : tests check_2d81521eaaf1_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十条（节选）　禁止以备案、注册、年检、认定、认证、指定、要求设立分支机构等形式设定或者变相设定市场准入障碍。
直接禁止行为
-/
def check_5d38638ae8f6_10 : Rule := ⟨.direct, "", "", "以备案、注册、年检、认定、认证、指定、要求设立分支机构等形式设定或者变相设定市场准入障碍"⟩
theorem rule_5d38638ae8f6_10 (e : Evidence) :
    review check_5d38638ae8f6_10 e = .conflict ↔ conflictFacts check_5d38638ae8f6_10 e :=
  conflict_iff check_5d38638ae8f6_10 e
example : tests check_5d38638ae8f6_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第二十一条（节选）　在气候可行性论证活动中禁止伪造气象资料或者其他原始资料、出具虚假论证报告。
直接禁止行为
-/
def check_0e237a72c83b_21 : Rule := ⟨.direct, "在气候可行性论证活动中", "", "伪造气象资料或者其他原始资料、出具虚假论证报告"⟩
theorem rule_0e237a72c83b_21 (e : Evidence) :
    review check_0e237a72c83b_21 e = .conflict ↔ conflictFacts check_0e237a72c83b_21 e :=
  conflict_iff check_0e237a72c83b_21 e
example : tests check_0e237a72c83b_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183776ca66a3d78
原文节选
第二十九条（节选）　其他组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_161f3c56700e_29 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_161f3c56700e_29 (e : Evidence) :
    review check_161f3c56700e_29 e = .conflict ↔ conflictFacts check_161f3c56700e_29 e :=
  conflict_iff check_161f3c56700e_29 e
example : tests check_161f3c56700e_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc1136eb3402
原文节选
第三十六条（节选）　未依法完成水资源论证工作的建设项目，建设单位不得开工建设和投产使用。
直接禁止行为
-/
def check_a0bbe7789089_36 : Rule := ⟨.direct, "未依法完成水资源论证工作的建设项目，建设单位", "", "开工建设和投产使用"⟩
theorem rule_a0bbe7789089_36 (e : Evidence) :
    review check_a0bbe7789089_36 e = .conflict ↔ conflictFacts check_a0bbe7789089_36 e :=
  conflict_iff check_a0bbe7789089_36 e
example : tests check_a0bbe7789089_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第十二条（节选）　禁止围湖造田和修建填湖工程。
直接禁止行为
-/
def check_228549236539_12 : Rule := ⟨.direct, "", "", "围湖造田和修建填湖工程"⟩
theorem rule_228549236539_12 (e : Evidence) :
    review check_228549236539_12 e = .conflict ↔ conflictFacts check_228549236539_12 e :=
  conflict_iff check_228549236539_12 e
example : tests check_228549236539_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十二条（节选）　江河故道、旧堤、原有工程设施等，不得擅自填堵、占用或者拆毁。
擅自行为限制
-/
def check_228549236539_32 : Rule := ⟨.unilateral, "江河故道、旧堤、原有工程设施等，", "擅自", "填堵、占用或者拆毁"⟩
theorem rule_228549236539_32 (e : Evidence) :
    review check_228549236539_32 e = .conflict ↔ conflictFacts check_228549236539_32 e :=
  conflict_iff check_228549236539_32 e
example : tests check_228549236539_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第三十六条（节选）　禁止非管理人员操作闸门。
直接禁止行为
-/
def check_228549236539_36 : Rule := ⟨.direct, "", "", "非管理人员操作闸门"⟩
theorem rule_228549236539_36 (e : Evidence) :
    review check_228549236539_36 e = .conflict ↔ conflictFacts check_228549236539_36 e :=
  conflict_iff check_228549236539_36 e
example : tests check_228549236539_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第二十五条（节选）　禁止伪造、倒卖、出租、出借或者以其他方式非法转让河道采砂许可证。
直接禁止行为
-/
def check_7414f8ad09ff_25 : Rule := ⟨.direct, "", "", "伪造、倒卖、出租、出借或者以其他方式非法转让河道采砂许可证"⟩
theorem rule_7414f8ad09ff_25 (e : Evidence) :
    review check_7414f8ad09ff_25 e = .conflict ↔ conflictFacts check_7414f8ad09ff_25 e :=
  conflict_iff check_7414f8ad09ff_25 e
example : tests check_7414f8ad09ff_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4cdbb9035a0
原文节选
第三十一条（节选）　采砂船舶（机具）不得在禁采区内滞留；
直接禁止行为
-/
def check_7414f8ad09ff_31 : Rule := ⟨.direct, "采砂船舶（机具）", "", "在禁采区内滞留"⟩
theorem rule_7414f8ad09ff_31 (e : Evidence) :
    review check_7414f8ad09ff_31 e = .conflict ↔ conflictFacts check_7414f8ad09ff_31 e :=
  conflict_iff check_7414f8ad09ff_31 e
example : tests check_7414f8ad09ff_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第三十八条（节选）　人员密集场所的门窗不得设置影响逃生和灭火救援的障碍物。
直接禁止行为
-/
def check_af7a4912421b_38 : Rule := ⟨.direct, "人员密集场所的门窗", "", "设置影响逃生和灭火救援的障碍物"⟩
theorem rule_af7a4912421b_38 (e : Evidence) :
    review check_af7a4912421b_38 e = .conflict ↔ conflictFacts check_af7a4912421b_38 e :=
  conflict_iff check_af7a4912421b_38 e
example : tests check_af7a4912421b_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六十三条（节选）　国家综合性消防救援队、专职消防救援队、综合性应急救援队扑救火灾、应急救援，不得收取任何费用。
直接禁止行为
-/
def check_af7a4912421b_63 : Rule := ⟨.direct, "国家综合性消防救援队、专职消防救援队、综合性应急救援队扑救火灾、应急救援，", "", "收取任何费用"⟩
theorem rule_af7a4912421b_63 (e : Evidence) :
    review check_af7a4912421b_63 e = .conflict ↔ conflictFacts check_af7a4912421b_63 e :=
  conflict_iff check_af7a4912421b_63 e
example : tests check_af7a4912421b_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省涉案物品价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac92bc90ccf
原文节选
第十九条（节选）　价格主管部门的涉案物品价格鉴证机构开展涉案物品价格鉴证工作，不得收取任何费用。
直接禁止行为
-/
def check_d005060d1f86_19 : Rule := ⟨.direct, "价格主管部门的涉案物品价格鉴证机构开展涉案物品价格鉴证工作，", "", "收取任何费用"⟩
theorem rule_d005060d1f86_19 (e : Evidence) :
    review check_d005060d1f86_19 e = .conflict ↔ conflictFacts check_d005060d1f86_19 e :=
  conflict_iff check_d005060d1f86_19 e
example : tests check_d005060d1f86_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十三条（节选）　水库养鱼不得影响饮用水水源、灌溉、通航、防洪、发电和大坝安全。
直接禁止行为
-/
def check_1aa3b7c3a431_33 : Rule := ⟨.direct, "水库养鱼", "", "影响饮用水水源、灌溉、通航、防洪、发电和大坝安全"⟩
theorem rule_1aa3b7c3a431_33 (e : Evidence) :
    review check_1aa3b7c3a431_33 e = .conflict ↔ conflictFacts check_1aa3b7c3a431_33 e :=
  conflict_iff check_1aa3b7c3a431_33 e
example : tests check_1aa3b7c3a431_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十四条（节选）　禁止围湖造地、围湖养殖。
直接禁止行为
-/
def check_1aa3b7c3a431_34 : Rule := ⟨.direct, "", "", "围湖造地、围湖养殖"⟩
theorem rule_1aa3b7c3a431_34 (e : Evidence) :
    review check_1aa3b7c3a431_34 e = .conflict ↔ conflictFacts check_1aa3b7c3a431_34 e :=
  conflict_iff check_1aa3b7c3a431_34 e
example : tests check_1aa3b7c3a431_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837770fbec3da5
原文节选
第三十五条（节选）　禁止使用电鱼、毒鱼、炸鱼等破坏渔业资源的方法进行捕捞。
直接禁止行为
-/
def check_1aa3b7c3a431_35 : Rule := ⟨.direct, "", "", "使用电鱼、毒鱼、炸鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_1aa3b7c3a431_35 (e : Evidence) :
    review check_1aa3b7c3a431_35 e = .conflict ↔ conflictFacts check_1aa3b7c3a431_35 e :=
  conflict_iff check_1aa3b7c3a431_35 e
example : tests check_1aa3b7c3a431_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第十七条（节选）　严禁抢渡和强迫渡工违章渡运。
直接禁止行为
-/
def check_d7b5c707d80f_17 : Rule := ⟨.direct, "", "", "抢渡和强迫渡工违章渡运"⟩
theorem rule_d7b5c707d80f_17 (e : Evidence) :
    review check_d7b5c707d80f_17 e = .conflict ↔ conflictFacts check_d7b5c707d80f_17 e :=
  conflict_iff check_d7b5c707d80f_17 e
example : tests check_d7b5c707d80f_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第二十一条（节选）　新建湿地公园与自然保护区、森林公园、风景名胜区等不得重叠或者交叉。
直接禁止行为
-/
def check_017f367cf7cb_21 : Rule := ⟨.direct, "新建湿地公园与自然保护区、森林公园、风景名胜区等", "", "重叠或者交叉"⟩
theorem rule_017f367cf7cb_21 (e : Evidence) :
    review check_017f367cf7cb_21 e = .conflict ↔ conflictFacts check_017f367cf7cb_21 e :=
  conflict_iff check_017f367cf7cb_21 e
example : tests check_017f367cf7cb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第三十九条（节选）　候鸟越冬期间，在鄱阳湖湿地区域内的国家级湿地自然保护区不得从事破坏候鸟栖息和觅食环境的活动。
直接禁止行为
-/
def check_017f367cf7cb_39 : Rule := ⟨.direct, "候鸟越冬期间，在鄱阳湖湿地区域内的国家级湿地自然保护区", "", "从事破坏候鸟栖息和觅食环境的活动"⟩
theorem rule_017f367cf7cb_39 (e : Evidence) :
    review check_017f367cf7cb_39 e = .conflict ↔ conflictFacts check_017f367cf7cb_39 e :=
  conflict_iff check_017f367cf7cb_39 e
example : tests check_017f367cf7cb_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9a4a4c8087d
原文节选
第四十三条（节选）　禁止移民返迁。
直接禁止行为
-/
def check_017f367cf7cb_43 : Rule := ⟨.direct, "", "", "移民返迁"⟩
theorem rule_017f367cf7cb_43 (e : Evidence) :
    review check_017f367cf7cb_43 e = .conflict ↔ conflictFacts check_017f367cf7cb_43 e :=
  conflict_iff check_017f367cf7cb_43 e
example : tests check_017f367cf7cb_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192796cfcd31063
原文节选
第十二条（节选）　禁止生产、销售假冒他人注册商标的烟草制品。
直接禁止行为
-/
def check_e30e448815a4_12 : Rule := ⟨.direct, "", "", "生产、销售假冒他人注册商标的烟草制品"⟩
theorem rule_e30e448815a4_12 (e : Evidence) :
    review check_e30e448815a4_12 e = .conflict ↔ conflictFacts check_e30e448815a4_12 e :=
  conflict_iff check_e30e448815a4_12 e
example : tests check_e30e448815a4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第五十八条（节选）　物业管理区域内按照规划建设的公共建筑和共用设施，不得擅自改变用途。
擅自行为限制
-/
def check_6f620ce6e5e2_58 : Rule := ⟨.unilateral, "物业管理区域内按照规划建设的公共建筑和共用设施，", "擅自", "改变用途"⟩
theorem rule_6f620ce6e5e2_58 (e : Evidence) :
    review check_6f620ce6e5e2_58 e = .conflict ↔ conflictFacts check_6f620ce6e5e2_58 e :=
  conflict_iff check_6f620ce6e5e2_58 e
example : tests check_6f620ce6e5e2_58 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第四十一条（节选）　禁止伪造、变造或者使用伪造、变造的特种设备检验、检测结果和鉴定结论。
直接禁止行为
-/
def check_b111b306bc3f_41 : Rule := ⟨.direct, "", "", "伪造、变造或者使用伪造、变造的特种设备检验、检测结果和鉴定结论"⟩
theorem rule_b111b306bc3f_41 (e : Evidence) :
    review check_b111b306bc3f_41 e = .conflict ↔ conflictFacts check_b111b306bc3f_41 e :=
  conflict_iff check_b111b306bc3f_41 e
example : tests check_b111b306bc3f_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第二十七条（节选）　长江九江段、鄱阳湖、赣江、抚河、信江、饶河、修河干流及其沿岸地表水环境风险安全距离范围内，禁止新建、改建、扩建医药、化工、农药、电镀、制革、印染、造纸、矿山采选、冶炼、焦化等严重污染水环境的项目。
直接禁止行为
-/
def check_d9d8aef24565_27 : Rule := ⟨.direct, "长江九江段、鄱阳湖、赣江、抚河、信江、饶河、修河干流及其沿岸地表水环境风险安全距离范围内，", "", "新建、改建、扩建医药、化工、农药、电镀、制革、印染、造纸、矿山采选、冶炼、焦化等严重污染水环境的项目"⟩
theorem rule_d9d8aef24565_27 (e : Evidence) :
    review check_d9d8aef24565_27 e = .conflict ↔ conflictFacts check_d9d8aef24565_27 e :=
  conflict_iff check_d9d8aef24565_27 e
example : tests check_d9d8aef24565_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第二十八条（节选）　禁止私设暗管或者采取其他规避监管的方式排放水污染物。
直接禁止行为
-/
def check_d9d8aef24565_28 : Rule := ⟨.direct, "", "", "私设暗管或者采取其他规避监管的方式排放水污染物"⟩
theorem rule_d9d8aef24565_28 (e : Evidence) :
    review check_d9d8aef24565_28 e = .conflict ↔ conflictFacts check_d9d8aef24565_28 e :=
  conflict_iff check_d9d8aef24565_28 e
example : tests check_d9d8aef24565_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第三十二条（节选）　禁止向城区湖泊排放各类污染物。
直接禁止行为
-/
def check_d9d8aef24565_32 : Rule := ⟨.direct, "", "", "向城区湖泊排放各类污染物"⟩
theorem rule_d9d8aef24565_32 (e : Evidence) :
    review check_d9d8aef24565_32 e = .conflict ↔ conflictFacts check_d9d8aef24565_32 e :=
  conflict_iff check_d9d8aef24565_32 e
example : tests check_d9d8aef24565_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十条（节选）　在居民密集区，不得现场搅拌石灰、熬炼沥青；
直接禁止行为
-/
def check_d9d8aef24565_40 : Rule := ⟨.direct, "在居民密集区，", "", "现场搅拌石灰、熬炼沥青"⟩
theorem rule_d9d8aef24565_40 (e : Evidence) :
    review check_d9d8aef24565_40 e = .conflict ↔ conflictFacts check_d9d8aef24565_40 e :=
  conflict_iff check_d9d8aef24565_40 e
example : tests check_d9d8aef24565_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十二条（节选）　禁止在人口集中区域从事经营性的露天喷漆或者其他散发大气污染物的作业。
直接禁止行为
-/
def check_d9d8aef24565_42 : Rule := ⟨.direct, "", "", "在人口集中区域从事经营性的露天喷漆或者其他散发大气污染物的作业"⟩
theorem rule_d9d8aef24565_42 (e : Evidence) :
    review check_d9d8aef24565_42 e = .conflict ↔ conflictFacts check_d9d8aef24565_42 e :=
  conflict_iff check_d9d8aef24565_42 e
example : tests check_d9d8aef24565_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第四十九条（节选）　饮食服务业不得使用以聚苯乙烯、聚乙烯或者聚丙烯为原料的不可降解的一次性食品容器。
直接禁止行为
-/
def check_d9d8aef24565_49 : Rule := ⟨.direct, "饮食服务业", "", "使用以聚苯乙烯、聚乙烯或者聚丙烯为原料的不可降解的一次性食品容器"⟩
theorem rule_d9d8aef24565_49 (e : Evidence) :
    review check_d9d8aef24565_49 e = .conflict ↔ conflictFacts check_d9d8aef24565_49 e :=
  conflict_iff check_d9d8aef24565_49 e
example : tests check_d9d8aef24565_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十一条（节选）　火车、汽车、船舶上的固体废物不得向铁路、道路两侧及水域倾倒。
直接禁止行为
-/
def check_d9d8aef24565_51 : Rule := ⟨.direct, "火车、汽车、船舶上的固体废物", "", "向铁路、道路两侧及水域倾倒"⟩
theorem rule_d9d8aef24565_51 (e : Evidence) :
    review check_d9d8aef24565_51 e = .conflict ↔ conflictFacts check_d9d8aef24565_51 e :=
  conflict_iff check_d9d8aef24565_51 e
example : tests check_d9d8aef24565_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十四条（节选）　在城市市区的医疗区、文教科研区和机关或者居民住宅区等噪声敏感建筑物集中区域内，禁止夜间和午间进行产生噪声污染的建筑施工作业。
直接禁止行为
-/
def check_d9d8aef24565_54 : Rule := ⟨.direct, "在城市市区的医疗区、文教科研区和机关或者居民住宅区等噪声敏感建筑物集中区域内，", "", "夜间和午间进行产生噪声污染的建筑施工作业"⟩
theorem rule_d9d8aef24565_54 (e : Evidence) :
    review check_d9d8aef24565_54 e = .conflict ↔ conflictFacts check_d9d8aef24565_54 e :=
  conflict_iff check_d9d8aef24565_54 e
example : tests check_d9d8aef24565_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省环境污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c2c91356
原文节选
第五十八条（节选）　禁止在建筑物内部的过道、楼梯、出口等公用地方安装空调器的室外机。
直接禁止行为
-/
def check_d9d8aef24565_58 : Rule := ⟨.direct, "", "", "在建筑物内部的过道、楼梯、出口等公用地方安装空调器的室外机"⟩
theorem rule_d9d8aef24565_58 (e : Evidence) :
    review check_d9d8aef24565_58 e = .conflict ↔ conflictFacts check_d9d8aef24565_58 e :=
  conflict_iff check_d9d8aef24565_58 e
example : tests check_d9d8aef24565_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省电信条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0772b63aa0
原文节选
第十条（节选）　电信业务经营者不得向未依法办理电信业务经营许可的单位或者个人提供用于经营电信业务的电信资源或者提供网络接入、业务接入服务。
直接禁止行为
-/
def check_e12f1ac97a7b_10 : Rule := ⟨.direct, "电信业务经营者", "", "向未依法办理电信业务经营许可的单位或者个人提供用于经营电信业务的电信资源或者提供网络接入、业务接入服务"⟩
theorem rule_e12f1ac97a7b_10 (e : Evidence) :
    review check_e12f1ac97a7b_10 e = .conflict ↔ conflictFacts check_e12f1ac97a7b_10 e :=
  conflict_iff check_e12f1ac97a7b_10 e
example : tests check_e12f1ac97a7b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第七条（节选）　禁止国家工作人员以投资、入股等方式从事或者参与矿产资源的勘查、开采经营活动。
直接禁止行为
-/
def check_bf45389dc0e3_7 : Rule := ⟨.direct, "", "", "国家工作人员以投资、入股等方式从事或者参与矿产资源的勘查、开采经营活动"⟩
theorem rule_bf45389dc0e3_7 (e : Evidence) :
    review check_bf45389dc0e3_7 e = .conflict ↔ conflictFacts check_bf45389dc0e3_7 e :=
  conflict_iff check_bf45389dc0e3_7 e
example : tests check_bf45389dc0e3_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef13e72ee7
原文节选
第五十三条（节选）　禁止采用危及安全生产的设备、工艺开采矿产资源。
直接禁止行为
-/
def check_bf45389dc0e3_53 : Rule := ⟨.direct, "", "", "采用危及安全生产的设备、工艺开采矿产资源"⟩
theorem rule_bf45389dc0e3_53 (e : Evidence) :
    review check_bf45389dc0e3_53 e = .conflict ↔ conflictFacts check_bf45389dc0e3_53 e :=
  conflict_iff check_bf45389dc0e3_53 e
example : tests check_bf45389dc0e3_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《江西省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f28cabe1838
原文节选
第十七条（节选）　任何单位和个人不得冒领、冒用、盗用他人社会保障卡；
直接禁止行为
-/
def check_d885dd701812_17 : Rule := ⟨.direct, "任何单位和个人", "", "冒领、冒用、盗用他人社会保障卡"⟩
theorem rule_d885dd701812_17 (e : Evidence) :
    review check_d885dd701812_17 e = .conflict ↔ conflictFacts check_d885dd701812_17 e :=
  conflict_iff check_d885dd701812_17 e
example : tests check_d885dd701812_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
