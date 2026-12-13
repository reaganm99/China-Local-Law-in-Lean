import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广西壮族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181812ddeec01813bfd04912417
原文节选
第三十四条（节选）　禁止个人和未依法取得废弃电器电子产品处理资格的单位对废弃电器电子产品进行拆解、利用和处置。
直接禁止行为
-/
def check_1bb91f5e4999_34 : Rule := ⟨.direct, "", "", "个人和未依法取得废弃电器电子产品处理资格的单位对废弃电器电子产品进行拆解、利用和处置"⟩
theorem rule_1bb91f5e4999_34 (e : Evidence) :
    review check_1bb91f5e4999_34 e = .conflict ↔ conflictFacts check_1bb91f5e4999_34 e :=
  conflict_iff check_1bb91f5e4999_34 e
example : tests check_1bb91f5e4999_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
原文节选
第二十九条（节选）　禁止以语言、文字、图片、电子信息、肢体动作等方式对妇女实施性骚扰。
直接禁止行为
-/
def check_33663d30cb0a_29 : Rule := ⟨.direct, "", "", "以语言、文字、图片、电子信息、肢体动作等方式对妇女实施性骚扰"⟩
theorem rule_33663d30cb0a_29 (e : Evidence) :
    review check_33663d30cb0a_29 e = .conflict ↔ conflictFacts check_33663d30cb0a_29 e :=
  conflict_iff check_33663d30cb0a_29 e
example : tests check_33663d30cb0a_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb612cc913605
原文节选
第三十二条（节选）　禁止刻划、涂污、损坏文物以及损坏文物保护设施。
直接禁止行为
-/
def check_9a7551d8aa07_32 : Rule := ⟨.direct, "", "", "刻划、涂污、损坏文物以及损坏文物保护设施"⟩
theorem rule_9a7551d8aa07_32 (e : Evidence) :
    review check_9a7551d8aa07_32 e = .conflict ↔ conflictFacts check_9a7551d8aa07_32 e :=
  conflict_iff check_9a7551d8aa07_32 e
example : tests check_9a7551d8aa07_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca9d17d30351
原文节选
第四十条（节选）　室内公共场所、室内公共办公场所和公共交通工具内禁止吸烟（包括电子烟）。
直接禁止行为
-/
def check_ffdad61ffdf1_40 : Rule := ⟨.direct, "室内公共场所、室内公共办公场所和公共交通工具内", "", "吸烟（包括电子烟）"⟩
theorem rule_ffdad61ffdf1_40 (e : Evidence) :
    review check_ffdad61ffdf1_40 e = .conflict ↔ conflictFacts check_ffdad61ffdf1_40 e :=
  conflict_iff check_ffdad61ffdf1_40 e
example : tests check_ffdad61ffdf1_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第二十五条（节选）　任何机关或者单位不得向台湾同胞依法设立的个体工商户和农业企业违法集资、摊派财物或者进行法律、法规、规章规定以外的检查、罚款；
直接禁止行为
-/
def check_f121466f2ac8_25 : Rule := ⟨.direct, "任何机关或者单位", "", "向台湾同胞依法设立的个体工商户和农业企业违法集资、摊派财物或者进行法律、法规、规章规定以外的检查、罚款"⟩
theorem rule_f121466f2ac8_25 (e : Evidence) :
    review check_f121466f2ac8_25 e = .conflict ↔ conflictFacts check_f121466f2ac8_25 e :=
  conflict_iff check_f121466f2ac8_25 e
example : tests check_f121466f2ac8_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
