import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文节选
第十九条（节选）　在仰韶文化遗址建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌；
直接禁止行为
-/
def check_249386732b22_19 : Rule := ⟨.direct, "在仰韶文化遗址建设控制地带内进行建设工程，", "", "破坏文物保护单位的历史风貌"⟩
theorem rule_249386732b22_19 (e : Evidence) :
    review check_249386732b22_19 e = .conflict ↔ conflictFacts check_249386732b22_19 e :=
  conflict_iff check_249386732b22_19 e
example : tests check_249386732b22_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十三条（节选）　禁止擅自关闭、闲置或者拆除生活垃圾处理设施、场所。
擅自行为限制
-/
def check_82213b7c4ea9_23 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除生活垃圾处理设施、场所"⟩
theorem rule_82213b7c4ea9_23 (e : Evidence) :
    review check_82213b7c4ea9_23 e = .conflict ↔ conflictFacts check_82213b7c4ea9_23 e :=
  conflict_iff check_82213b7c4ea9_23 e
example : tests check_82213b7c4ea9_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十八条（节选）　不得无许可证清运和随意倾倒。
直接禁止行为
-/
def check_6706978b09b5_28 : Rule := ⟨.direct, "", "", "无许可证清运和随意倾倒"⟩
theorem rule_6706978b09b5_28 (e : Evidence) :
    review check_6706978b09b5_28 e = .conflict ↔ conflictFacts check_6706978b09b5_28 e :=
  conflict_iff check_6706978b09b5_28 e
example : tests check_6706978b09b5_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第三十七条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_6706978b09b5_37 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_6706978b09b5_37 (e : Evidence) :
    review check_6706978b09b5_37 e = .conflict ↔ conflictFacts check_6706978b09b5_37 e :=
  conflict_iff check_6706978b09b5_37 e
example : tests check_6706978b09b5_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三门峡市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01945d715b7a32bc
原文节选
第十六条（节选）　从事居家社区养老服务的组织及其工作人员不得侵犯所服务老年人的人身权、财产权等合法权益。
直接禁止行为
-/
def check_5af196fa6a08_16 : Rule := ⟨.direct, "从事居家社区养老服务的组织及其工作人员", "", "侵犯所服务老年人的人身权、财产权等合法权益"⟩
theorem rule_5af196fa6a08_16 (e : Evidence) :
    review check_5af196fa6a08_16 e = .conflict ↔ conflictFacts check_5af196fa6a08_16 e :=
  conflict_iff check_5af196fa6a08_16 e
example : tests check_5af196fa6a08_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第二十条（节选）　禁止破坏、损毁、侵占或者歪曲、丑化、亵渎红色资源。
直接禁止行为
-/
def check_481235dcac19_20 : Rule := ⟨.direct, "", "", "破坏、损毁、侵占或者歪曲、丑化、亵渎红色资源"⟩
theorem rule_481235dcac19_20 (e : Evidence) :
    review check_481235dcac19_20 e = .conflict ↔ conflictFacts check_481235dcac19_20 e :=
  conflict_iff check_481235dcac19_20 e
example : tests check_481235dcac19_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十四条（节选）　禁止在小秦岭保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_c3e40b26f7a9_14 : Rule := ⟨.direct, "", "", "在小秦岭保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_c3e40b26f7a9_14 (e : Evidence) :
    review check_c3e40b26f7a9_14 e = .conflict ↔ conflictFacts check_c3e40b26f7a9_14 e :=
  conflict_iff check_c3e40b26f7a9_14 e
example : tests check_c3e40b26f7a9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第十六条（节选）　禁止开设与保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_c3e40b26f7a9_16 : Rule := ⟨.direct, "", "", "开设与保护方向不一致的参观、旅游项目"⟩
theorem rule_c3e40b26f7a9_16 (e : Evidence) :
    review check_c3e40b26f7a9_16 e = .conflict ↔ conflictFacts check_c3e40b26f7a9_16 e :=
  conflict_iff check_c3e40b26f7a9_16 e
example : tests check_c3e40b26f7a9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
