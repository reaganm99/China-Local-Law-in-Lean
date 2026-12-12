import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十五条（节选）　农药、肥料等农业投入品生产者、销售者和使用者，应当及时回收包装废弃物、农用薄膜，
及时办理
-/
def check_3b262f58a21a_15 : Rule := ⟨.time, "农药、肥料等农业投入品生产者、销售者和使用者，", "及时", "回收包装废弃物、农用薄膜"⟩
theorem rule_3b262f58a21a_15 (e : Evidence) :
    review check_3b262f58a21a_15 e = .complete ↔ fulfilled check_3b262f58a21a_15 e :=
  complete_iff check_3b262f58a21a_15 e
example : tests check_3b262f58a21a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十二条（节选）　县（市、区）人民政府文化和旅游主管部门应当定期组织开展古山寨资源普查，
周期办理
-/
def check_16098b8f2cf0_12 : Rule := ⟨.period, "县（市、区）人民政府文化和旅游主管部门", "定期", "组织开展古山寨资源普查"⟩
theorem rule_16098b8f2cf0_12 (e : Evidence) :
    review check_16098b8f2cf0_12 e = .complete ↔ fulfilled check_16098b8f2cf0_12 e :=
  complete_iff check_16098b8f2cf0_12 e
example : tests check_16098b8f2cf0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市城市生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a394fc24dcd
原文节选
第二十一条（节选）　生活垃圾清扫作业区域和责任主体应当按照《湖北省城市市容和环境卫生管理条例》相关规定予以确定。
依指定依据办理
-/
def check_c79171b821f6_21 : Rule := ⟨.basis, "生活垃圾清扫作业区域和责任主体", "按照《湖北省城市市容和环境卫生管理条例》相关规定", "予以确定"⟩
theorem rule_c79171b821f6_21 (e : Evidence) :
    review check_c79171b821f6_21 e = .complete ↔ fulfilled check_c79171b821f6_21 e :=
  complete_iff check_c79171b821f6_21 e
example : tests check_c79171b821f6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第二十八条（节选）　市、县（市）人民政府应当及时制定管理办法，
及时办理
-/
def check_67eb48eeb82e_28 : Rule := ⟨.time, "市、县（市）人民政府", "及时", "制定管理办法"⟩
theorem rule_67eb48eeb82e_28 (e : Evidence) :
    review check_67eb48eeb82e_28 e = .complete ↔ fulfilled check_67eb48eeb82e_28 e :=
  complete_iff check_67eb48eeb82e_28 e
example : tests check_67eb48eeb82e_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十一条（节选）　有关行政主管部门应当向社会公布举报、投诉的方式、流程和办理时限。
社会公开
-/
def check_67eb48eeb82e_31 : Rule := ⟨.publicNotice, "有关行政主管部门", "向社会", "公布举报、投诉的方式、流程和办理时限"⟩
theorem rule_67eb48eeb82e_31 (e : Evidence) :
    review check_67eb48eeb82e_31 e = .complete ↔ fulfilled check_67eb48eeb82e_31 e :=
  complete_iff check_67eb48eeb82e_31 e
example : tests check_67eb48eeb82e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十二条（节选）　属于违法行为的，应当及时予以制止，
及时办理
-/
def check_67eb48eeb82e_32 : Rule := ⟨.time, "属于违法行为的，", "及时", "予以制止"⟩
theorem rule_67eb48eeb82e_32 (e : Evidence) :
    review check_67eb48eeb82e_32 e = .complete ↔ fulfilled check_67eb48eeb82e_32 e :=
  complete_iff check_67eb48eeb82e_32 e
example : tests check_67eb48eeb82e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第二十二条（节选）　县级以上人民政府生态环境主管部门应当会同有关部门对沮漳河流域入河排污口进行排查、溯源和监测，
会同办理
-/
def check_44290cc1c61a_22 : Rule := ⟨.joint, "县级以上人民政府生态环境主管部门", "会同有关部门", "对沮漳河流域入河排污口进行排查、溯源和监测"⟩
theorem rule_44290cc1c61a_22 (e : Evidence) :
    review check_44290cc1c61a_22 e = .complete ↔ fulfilled check_44290cc1c61a_22 e :=
  complete_iff check_44290cc1c61a_22 e
example : tests check_44290cc1c61a_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第四十二条（节选）　县级以上人民政府应当定期向本级人民代表大会常务委员会报告沮漳河流域保护工作情况，
周期办理
-/
def check_44290cc1c61a_42 : Rule := ⟨.period, "县级以上人民政府", "定期", "向本级人民代表大会常务委员会报告沮漳河流域保护工作情况"⟩
theorem rule_44290cc1c61a_42 (e : Evidence) :
    review check_44290cc1c61a_42 e = .complete ↔ fulfilled check_44290cc1c61a_42 e :=
  complete_iff check_44290cc1c61a_42 e
example : tests check_44290cc1c61a_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
原文节选
第七条（节选）　市场监督管理部门应当向社会公开电动自行车获得强制性产品认证相关信息的查询途径。
社会公开
-/
def check_21b60e3b6c96_7 : Rule := ⟨.publicNotice, "市场监督管理部门", "向社会", "公开电动自行车获得强制性产品认证相关信息的查询途径"⟩
theorem rule_21b60e3b6c96_7 (e : Evidence) :
    review check_21b60e3b6c96_7 e = .complete ↔ fulfilled check_21b60e3b6c96_7 e :=
  complete_iff check_21b60e3b6c96_7 e
example : tests check_21b60e3b6c96_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市长渠世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc6b061b4acc
原文节选
第十九条（节选）　相关县（市）人民政府生态环境主管部门应当会同水行政、农业农村部门加强对长渠水质监测。
会同办理
-/
def check_43be02072cd9_19 : Rule := ⟨.joint, "相关县（市）人民政府生态环境主管部门", "会同水行政、农业农村部门", "加强对长渠水质监测"⟩
theorem rule_43be02072cd9_19 (e : Evidence) :
    review check_43be02072cd9_19 e = .complete ↔ fulfilled check_43be02072cd9_19 e :=
  complete_iff check_43be02072cd9_19 e
example : tests check_43be02072cd9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第八条（节选）　文化主管部门应当会同相关部门对本市老字号企业的传统工艺、传统技艺的存续状态开展调查，
会同办理
-/
def check_0211900403ca_8 : Rule := ⟨.joint, "文化主管部门", "会同相关部门", "对本市老字号企业的传统工艺、传统技艺的存续状态开展调查"⟩
theorem rule_0211900403ca_8 (e : Evidence) :
    review check_0211900403ca_8 e = .complete ↔ fulfilled check_0211900403ca_8 e :=
  complete_iff check_0211900403ca_8 e
example : tests check_0211900403ca_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
