import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第三十三条（节选）　建设单位已经注销或者无法承担相应管理责任且尚未成立业主大会的，物业服务企业退出物业管理区域三个月前应当书面告知业主及物业所在地乡镇人民政府、街道办事处。
书面方式
-/
def check_dab41733de86_33 : Rule := ⟨.written, "建设单位已经注销或者无法承担相应管理责任且尚未成立业主大会的，物业服务企业退出物业管理区域三个月前", "书面", "告知业主及物业所在地乡镇人民政府、街道办事处"⟩
theorem rule_dab41733de86_33 (e : Evidence) :
    review check_dab41733de86_33 e = .complete ↔ fulfilled check_dab41733de86_33 e :=
  complete_iff check_dab41733de86_33 e
example : tests check_dab41733de86_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第五十一条（节选）　物业专项维修资金本息余额不足首期交存额的百分之三十时，维修资金管理机构应当及时通知相应物业管理区域的业主委员会组织续交。
及时办理
-/
def check_dab41733de86_51 : Rule := ⟨.time, "物业专项维修资金本息余额不足首期交存额的百分之三十时，维修资金管理机构", "及时", "通知相应物业管理区域的业主委员会组织续交"⟩
theorem rule_dab41733de86_51 (e : Evidence) :
    review check_dab41733de86_51 e = .complete ↔ fulfilled check_dab41733de86_51 e :=
  complete_iff check_dab41733de86_51 e
example : tests check_dab41733de86_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宣城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3bda035ae6
原文节选
第三十二条（节选）　水主管部门、环境保护主管部门应当会同住房和城乡建设主管部门建立城市水域信息监测系统及水体污染预警机制，
会同办理
-/
def check_48202f8019e7_32 : Rule := ⟨.joint, "水主管部门、环境保护主管部门", "会同住房和城乡建设主管部门", "建立城市水域信息监测系统及水体污染预警机制"⟩
theorem rule_48202f8019e7_32 (e : Evidence) :
    review check_48202f8019e7_32 e = .complete ↔ fulfilled check_48202f8019e7_32 e :=
  complete_iff check_48202f8019e7_32 e
example : tests check_48202f8019e7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第七条（节选）　对在宣纸保护和发展工作中做出显著贡献的组织和个人，市和泾县人民政府应当按照国家和省有关规定予以表彰、奖励。
依指定依据办理
-/
def check_408092141103_7 : Rule := ⟨.basis, "对在宣纸保护和发展工作中做出显著贡献的组织和个人，市和泾县人民政府", "按照国家和省有关规定", "予以表彰、奖励"⟩
theorem rule_408092141103_7 (e : Evidence) :
    review check_408092141103_7 e = .complete ↔ fulfilled check_408092141103_7 e :=
  complete_iff check_408092141103_7 e
example : tests check_408092141103_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
