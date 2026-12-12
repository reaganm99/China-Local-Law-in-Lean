import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《永州市乡村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e44c4a5fc02f8
原文节选
第十九条（节选）　乡镇人民政府应当会同村民委员会指导建房户与建筑工匠或者施工单位签订施工合同，
会同办理
-/
def check_60a7b5b6846c_19 : Rule := ⟨.joint, "乡镇人民政府", "会同村民委员会", "指导建房户与建筑工匠或者施工单位签订施工合同"⟩
theorem rule_60a7b5b6846c_19 (e : Evidence) :
    review check_60a7b5b6846c_19 e = .complete ↔ fulfilled check_60a7b5b6846c_19 e :=
  complete_iff check_60a7b5b6846c_19 e
example : tests check_60a7b5b6846c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《永州市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f7ff9a4472
原文节选
第十二条（节选）　活动结束后，举办方应当及时清理场地，
及时办理
-/
def check_d0707bcd21d7_12 : Rule := ⟨.time, "活动结束后，举办方", "及时", "清理场地"⟩
theorem rule_d0707bcd21d7_12 (e : Evidence) :
    review check_d0707bcd21d7_12 e = .complete ↔ fulfilled check_d0707bcd21d7_12 e :=
  complete_iff check_d0707bcd21d7_12 e
example : tests check_d0707bcd21d7_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《永州市城乡农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d310bc5d11796
原文节选
第十一条（节选）　开办农贸市场应当依照有关法律、法规规定办理登记注册手续，
依指定依据办理
-/
def check_24c5a6cae68f_11 : Rule := ⟨.basis, "开办农贸市场", "依照有关法律、法规规定", "办理登记注册手续"⟩
theorem rule_24c5a6cae68f_11 (e : Evidence) :
    review check_24c5a6cae68f_11 e = .complete ↔ fulfilled check_24c5a6cae68f_11 e :=
  complete_iff check_24c5a6cae68f_11 e
example : tests check_24c5a6cae68f_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《永州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef046bd36b6
原文节选
第三十四条（节选）　受理投诉、举报的有关部门应当向社会公开不文明行为投诉举报方式、受理程序和办结时限等，
社会公开
-/
def check_3ac8cd2d41a5_34 : Rule := ⟨.publicNotice, "受理投诉、举报的有关部门", "向社会", "公开不文明行为投诉举报方式、受理程序和办结时限等"⟩
theorem rule_3ac8cd2d41a5_34 (e : Evidence) :
    review check_3ac8cd2d41a5_34 e = .complete ↔ fulfilled check_3ac8cd2d41a5_34 e :=
  complete_iff check_3ac8cd2d41a5_34 e
example : tests check_3ac8cd2d41a5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第十二条（节选）　邮政管理部门应当会同市场监管、商务等部门指导企业严格落实国家快递业绿色包装相关规定，
会同办理
-/
def check_e5618af11904_12 : Rule := ⟨.joint, "邮政管理部门", "会同市场监管、商务等部门", "指导企业严格落实国家快递业绿色包装相关规定"⟩
theorem rule_e5618af11904_12 (e : Evidence) :
    review check_e5618af11904_12 e = .complete ↔ fulfilled check_e5618af11904_12 e :=
  complete_iff check_e5618af11904_12 e
example : tests check_e5618af11904_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《永州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610d560905c4
原文节选
第二十五条（节选）　接受投诉、举报的相关部门应当及时进行处理，
及时办理
-/
def check_e5618af11904_25 : Rule := ⟨.time, "接受投诉、举报的相关部门", "及时", "进行处理"⟩
theorem rule_e5618af11904_25 (e : Evidence) :
    review check_e5618af11904_25 e = .complete ↔ fulfilled check_e5618af11904_25 e :=
  complete_iff check_e5618af11904_25 e
example : tests check_e5618af11904_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《永州市网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0a744ea63626
原文节选
第六条（节选）　网格划分和调整情况应当及时通报相关部门，
及时办理
-/
def check_1fbc785466e6_6 : Rule := ⟨.time, "网格划分和调整情况", "及时", "通报相关部门"⟩
theorem rule_1fbc785466e6_6 (e : Evidence) :
    review check_1fbc785466e6_6 e = .complete ↔ fulfilled check_1fbc785466e6_6 e :=
  complete_iff check_1fbc785466e6_6 e
example : tests check_1fbc785466e6_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
