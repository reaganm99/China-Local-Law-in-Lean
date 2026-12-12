import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第七条（节选）　公安、农业农村、城市管理综合执法等部门应当向社会公布电话、电子邮箱、网络平台等举报、投诉方式，
社会公开
-/
def check_e51e5c80cafb_7 : Rule := ⟨.publicNotice, "公安、农业农村、城市管理综合执法等部门", "向社会", "公布电话、电子邮箱、网络平台等举报、投诉方式"⟩
theorem rule_e51e5c80cafb_7 (e : Evidence) :
    review check_e51e5c80cafb_7 e = .complete ↔ fulfilled check_e51e5c80cafb_7 e :=
  complete_iff check_e51e5c80cafb_7 e
example : tests check_e51e5c80cafb_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第二十一条（节选）　新建、改建和扩建的公共停车场、专用停车场应当按照有关规定建设新能源汽车充电设施或者预留安装条件。
依指定依据办理
-/
def check_834900aadf97_21 : Rule := ⟨.basis, "新建、改建和扩建的公共停车场、专用停车场", "按照有关规定", "建设新能源汽车充电设施或者预留安装条件"⟩
theorem rule_834900aadf97_21 (e : Evidence) :
    review check_834900aadf97_21 e = .complete ↔ fulfilled check_834900aadf97_21 e :=
  complete_iff check_834900aadf97_21 e
example : tests check_834900aadf97_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第二十七条（节选）　受理举报事项的部门应当及时调查处理，
及时办理
-/
def check_dde4cba85065_27 : Rule := ⟨.time, "受理举报事项的部门", "及时", "调查处理"⟩
theorem rule_dde4cba85065_27 (e : Evidence) :
    review check_dde4cba85065_27 e = .complete ↔ fulfilled check_dde4cba85065_27 e :=
  complete_iff check_dde4cba85065_27 e
example : tests check_dde4cba85065_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十一条（节选）　已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会关系实际情况发生重大变化的，应当及时予以修改或者废止。
及时办理
-/
def check_738e59bdae18_61 : Rule := ⟨.time, "已经制定的地方性法规，所依据的上位法已经修改或者废止、所规范的社会关系实际情况发生重大变化的，", "及时", "予以修改或者废止"⟩
theorem rule_738e59bdae18_61 (e : Evidence) :
    review check_738e59bdae18_61 e = .complete ↔ fulfilled check_738e59bdae18_61 e :=
  complete_iff check_738e59bdae18_61 e
example : tests check_738e59bdae18_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第二十四条（节选）　餐饮经营者应当按照相关规定对餐厨废弃物进行处置，
依指定依据办理
-/
def check_dd01acd33b9b_24 : Rule := ⟨.basis, "餐饮经营者", "按照相关规定", "对餐厨废弃物进行处置"⟩
theorem rule_dd01acd33b9b_24 (e : Evidence) :
    review check_dd01acd33b9b_24 e = .complete ↔ fulfilled check_dd01acd33b9b_24 e :=
  complete_iff check_dd01acd33b9b_24 e
example : tests check_dd01acd33b9b_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
