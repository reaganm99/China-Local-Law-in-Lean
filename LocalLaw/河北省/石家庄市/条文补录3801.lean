import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第二条（节选）　本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，必须遵守本条例。
遵守执行核对
-/
def check_c9f8eb2faa87_2 : Rule := ⟨"本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c9f8eb2faa87_2 (e : Evidence) :
    review check_c9f8eb2faa87_2 e = .unmet ↔ gap check_c9f8eb2faa87_2 e :=
  gap_iff check_c9f8eb2faa87_2 e
example : tests check_c9f8eb2faa87_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第二十一条（节选）　实行物业管理的建筑，物业服务人应当按照规定和约定承担建筑绿色运行、维护管理责任。
依规办理核对
-/
def check_28825b784aff_21 : Rule := ⟨"实行物业管理的建筑，物业服务人", none, .applyRule, "规定和约定",
    "规定和约定", [], some "承担建筑绿色运行、维护管理责任"⟩
theorem rule_28825b784aff_21 (e : Evidence) :
    review check_28825b784aff_21 e = .unmet ↔ gap check_28825b784aff_21 e :=
  gap_iff check_28825b784aff_21 e
example : tests check_28825b784aff_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第二十二条（节选）　生产经营清真肉品必须符合有关清真食品的规定。
符合要求核对
-/
def check_05399d7e0318_22 : Rule := ⟨"生产经营清真肉品", none, .matchRule, "有关清真食品的规定",
    "有关清真食品的规定", [], none⟩
theorem rule_05399d7e0318_22 (e : Evidence) :
    review check_05399d7e0318_22 e = .unmet ↔ gap check_05399d7e0318_22 e :=
  gap_iff check_05399d7e0318_22 e
example : tests check_05399d7e0318_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第三条（节选）　在西柏坡红色旅游区内从事保护管理、规划建设、经营服务、生产生活、参观游览、研学实践等活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_529e4f948d9e_3 : Rule := ⟨"在西柏坡红色旅游区内从事保护管理、规划建设、经营服务、生产生活、参观游览、研学实践等活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_529e4f948d9e_3 (e : Evidence) :
    review check_529e4f948d9e_3 e = .unmet ↔ gap check_529e4f948d9e_3 e :=
  gap_iff check_529e4f948d9e_3 e
example : tests check_529e4f948d9e_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
