import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十四条（节选）　在电气化铁路接触网及其支柱不得违反规定附挂通信、有线电视电缆等设施设备。
直接禁止行为
-/
def check_e0da50bc38ba_24 : Rule := ⟨.direct, "在电气化铁路接触网及其支柱", "", "违反规定附挂通信、有线电视电缆等设施设备"⟩
theorem rule_e0da50bc38ba_24 (e : Evidence) :
    review check_e0da50bc38ba_24 e = .conflict ↔ conflictFacts check_e0da50bc38ba_24 e :=
  conflict_iff check_e0da50bc38ba_24 e
example : tests check_e0da50bc38ba_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十八条（节选）　禁止在铁路电力线路导线两侧各五百米范围内放飞鸟类、升放无人驾驶航空器或者风筝、气球、孔明灯等低空飘浮物体。
直接禁止行为
-/
def check_e0da50bc38ba_28 : Rule := ⟨.direct, "", "", "在铁路电力线路导线两侧各五百米范围内放飞鸟类、升放无人驾驶航空器或者风筝、气球、孔明灯等低空飘浮物体"⟩
theorem rule_e0da50bc38ba_28 (e : Evidence) :
    review check_e0da50bc38ba_28 e = .conflict ↔ conflictFacts check_e0da50bc38ba_28 e :=
  conflict_iff check_e0da50bc38ba_28 e
example : tests check_e0da50bc38ba_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十八条（节选）　中小学校周边二百米范围内不得设立互联网上网服务营业场所、营业性歌舞娱乐场所、营业性游艺娱乐场所以及其他法律法规规定未成年人不宜进入的场所。
直接禁止行为
-/
def check_f20e1015ece9_38 : Rule := ⟨.direct, "中小学校周边二百米范围内", "", "设立互联网上网服务营业场所、营业性歌舞娱乐场所、营业性游艺娱乐场所以及其他法律法规规定未成年人不宜进入的场所"⟩
theorem rule_f20e1015ece9_38 (e : Evidence) :
    review check_f20e1015ece9_38 e = .conflict ↔ conflictFacts check_f20e1015ece9_38 e :=
  conflict_iff check_f20e1015ece9_38 e
example : tests check_f20e1015ece9_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第三十九条（节选）　电竞酒店、剧本娱乐等经营场所不得违规接待未成年人。
直接禁止行为
-/
def check_f20e1015ece9_39 : Rule := ⟨.direct, "电竞酒店、剧本娱乐等经营场所", "", "违规接待未成年人"⟩
theorem rule_f20e1015ece9_39 (e : Evidence) :
    review check_f20e1015ece9_39 e = .conflict ↔ conflictFacts check_f20e1015ece9_39 e :=
  conflict_iff check_f20e1015ece9_39 e
example : tests check_f20e1015ece9_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37ad43d31ea0
原文节选
第四十条（节选）　任何经营场所不得向未成年人提供或者出售烟酒。
直接禁止行为
-/
def check_f20e1015ece9_40 : Rule := ⟨.direct, "任何经营场所", "", "向未成年人提供或者出售烟酒"⟩
theorem rule_f20e1015ece9_40 (e : Evidence) :
    review check_f20e1015ece9_40 e = .conflict ↔ conflictFacts check_f20e1015ece9_40 e :=
  conflict_iff check_f20e1015ece9_40 e
example : tests check_f20e1015ece9_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第十二条（节选）　食品小作坊不得生产登记证载明的品种范围外的食品。
直接禁止行为
-/
def check_3a2b557dc59b_12 : Rule := ⟨.direct, "食品小作坊", "", "生产登记证载明的品种范围外的食品"⟩
theorem rule_3a2b557dc59b_12 (e : Evidence) :
    review check_3a2b557dc59b_12 e = .conflict ↔ conflictFacts check_3a2b557dc59b_12 e :=
  conflict_iff check_3a2b557dc59b_12 e
example : tests check_3a2b557dc59b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十三条（节选）　食品摊贩登记卡不得转让、出租、出借。
直接禁止行为
-/
def check_3a2b557dc59b_23 : Rule := ⟨.direct, "食品摊贩登记卡", "", "转让、出租、出借"⟩
theorem rule_3a2b557dc59b_23 (e : Evidence) :
    review check_3a2b557dc59b_23 e = .conflict ↔ conflictFacts check_3a2b557dc59b_23 e :=
  conflict_iff check_3a2b557dc59b_23 e
example : tests check_3a2b557dc59b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省食品生产加工小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfaf201e8f
原文节选
第二十八条（节选）　食品摊贩经营不得擅自扩大面积、变更经营种类、时间、地点。
擅自行为限制
-/
def check_3a2b557dc59b_28 : Rule := ⟨.unilateral, "食品摊贩经营", "擅自", "扩大面积、变更经营种类、时间、地点"⟩
theorem rule_3a2b557dc59b_28 (e : Evidence) :
    review check_3a2b557dc59b_28 e = .conflict ↔ conflictFacts check_3a2b557dc59b_28 e :=
  conflict_iff check_3a2b557dc59b_28 e
example : tests check_3a2b557dc59b_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广东省高等学校学生实习与毕业生就业见习条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec49f16762298
原文节选
第二十四条（节选）　学校组织学生实习，不得违反规定向实习学生收取费用。
直接禁止行为
-/
def check_ba9d2c273243_24 : Rule := ⟨.direct, "学校组织学生实习，", "", "违反规定向实习学生收取费用"⟩
theorem rule_ba9d2c273243_24 (e : Evidence) :
    review check_ba9d2c273243_24 e = .conflict ↔ conflictFacts check_ba9d2c273243_24 e :=
  conflict_iff check_ba9d2c273243_24 e
example : tests check_ba9d2c273243_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
