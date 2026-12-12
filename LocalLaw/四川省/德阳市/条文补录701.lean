import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《德阳市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0424d76ff5257
原文节选
第十一条（节选）　任何单位和个人不得在建（构）筑物沿街立面安装不符合城市容貌标准的外置式防护栏（网）、遮阳（雨）篷、空调外机及接水管等设施。
普遍禁止
-/
def check_44fc5c5e9d0f_11 : Rule := ⟨.publicActors, "任何单位和个人", "在建（构）筑物沿街立面安装不符合城市容貌标准的外置式防护栏（网）、遮阳（雨）篷、空调外机及接水管等设施", true⟩
theorem rule_44fc5c5e9d0f_11 (xs : List Entry) :
    review check_44fc5c5e9d0f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44fc5c5e9d0f_11 x :=
  witness _ _
example : tests check_44fc5c5e9d0f_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在区（市、县）人民政府有关部门的指导下做好本辖区的大气污染防治工作，加强大气环境隐患排查。
乡镇和街道职责
-/
def check_2f28138581ab_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在区（市、县）人民政府有关部门的指导下做好本辖区的大气污染防治工作，加强大气环境隐患排查", false⟩
theorem rule_2f28138581ab_4 (xs : List Entry) :
    review check_2f28138581ab_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f28138581ab_4 x :=
  witness _ _
example : tests check_2f28138581ab_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照县（市、区）精神文明建设委员会的统筹部署，落实本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_75944c281c74_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照县（市、区）精神文明建设委员会的统筹部署，落实本辖区文明行为促进工作", false⟩
theorem rule_75944c281c74_6 (xs : List Entry) :
    review check_75944c281c74_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75944c281c74_6 x :=
  witness _ _
example : tests check_75944c281c74_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处应当组织落实城乡环境综合治理责任区制度，开展经常性文明素养教育，推动移风易俗，治理陈规陋习。
乡镇和街道职责
-/
def check_75944c281c74_36 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织落实城乡环境综合治理责任区制度，开展经常性文明素养教育，推动移风易俗，治理陈规陋习", false⟩
theorem rule_75944c281c74_36 (xs : List Entry) :
    review check_75944c281c74_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75944c281c74_36 x :=
  witness _ _
example : tests check_75944c281c74_36 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
