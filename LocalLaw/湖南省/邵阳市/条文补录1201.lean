import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《邵阳市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcea538f5686
原文节选
第十一条（节选）　确因传统建筑的保护需要，无法按照标准和规范设置的，县（市、区）人民政府消防救援机构应当会同住建部门指导传统村落所在地乡（镇）人民政府、街道办事处、村（居）民委员会根据传统村落的实际情况制定消防安全保障方案。
会同办理
-/
def check_01c33a4a831a_11 : Rule := ⟨.joint, "确因传统建筑的保护需要，无法按照标准和规范设置的，县（市、区）人民政府消防救援机构", "会同住建部门", "指导传统村落所在地乡（镇）人民政府、街道办事处、村（居）民委员会根据传统村落的实际情况制定消防安全保障方案"⟩
theorem rule_01c33a4a831a_11 (e : Evidence) :
    review check_01c33a4a831a_11 e = .complete ↔ fulfilled check_01c33a4a831a_11 e :=
  complete_iff check_01c33a4a831a_11 e
example : tests check_01c33a4a831a_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第二十条（节选）　本市城市、县城规划区内列入保护名录的城市山体开挖或者改造，城市管理部门应当会同城乡规划、国土资源等行政主管部门组织专家对其进行论证，
会同办理
-/
def check_20e99a3c1324_20 : Rule := ⟨.joint, "本市城市、县城规划区内列入保护名录的城市山体开挖或者改造，城市管理部门", "会同城乡规划、国土资源等行政主管部门", "组织专家对其进行论证"⟩
theorem rule_20e99a3c1324_20 (e : Evidence) :
    review check_20e99a3c1324_20 e = .complete ↔ fulfilled check_20e99a3c1324_20 e :=
  complete_iff check_20e99a3c1324_20 e
example : tests check_20e99a3c1324_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第五条（节选）　生态环境主管部门和其他负有大气颗粒物污染防治监督管理职责的部门应当向社会公布统一的举报电话、电子邮箱等。
社会公开
-/
def check_a75f9036b285_5 : Rule := ⟨.publicNotice, "生态环境主管部门和其他负有大气颗粒物污染防治监督管理职责的部门", "向社会", "公布统一的举报电话、电子邮箱等"⟩
theorem rule_a75f9036b285_5 (e : Evidence) :
    review check_a75f9036b285_5 e = .complete ↔ fulfilled check_a75f9036b285_5 e :=
  complete_iff check_a75f9036b285_5 e
example : tests check_a75f9036b285_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第九条（节选）　违反本规定发布小广告中标明二维码等新型联络方式的，城市管理主管部门应当及时予以采集、识别，
及时办理
-/
def check_e0c8da5680cb_9 : Rule := ⟨.time, "违反本规定发布小广告中标明二维码等新型联络方式的，城市管理主管部门", "及时", "予以采集、识别"⟩
theorem rule_e0c8da5680cb_9 (e : Evidence) :
    review check_e0c8da5680cb_9 e = .complete ↔ fulfilled check_e0c8da5680cb_9 e :=
  complete_iff check_e0c8da5680cb_9 e
example : tests check_e0c8da5680cb_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邵阳市崀山脐橙产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193249a62c238fe
原文节选
第八条（节选）　崀山脐橙地理标志证明商标注册人应当向社会公布地理标志证明商标使用管理规定，
社会公开
-/
def check_225c2b875bbf_8 : Rule := ⟨.publicNotice, "崀山脐橙地理标志证明商标注册人", "向社会", "公布地理标志证明商标使用管理规定"⟩
theorem rule_225c2b875bbf_8 (e : Evidence) :
    review check_225c2b875bbf_8 e = .complete ↔ fulfilled check_225c2b875bbf_8 e :=
  complete_iff check_225c2b875bbf_8 e
example : tests check_225c2b875bbf_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十条（节选）　市、县（市、区）精神文明建设工作机构应当定期对本行政区域内文明行为促进工作现状进行评估，
周期办理
-/
def check_e495f8387536_20 : Rule := ⟨.period, "市、县（市、区）精神文明建设工作机构", "定期", "对本行政区域内文明行为促进工作现状进行评估"⟩
theorem rule_e495f8387536_20 (e : Evidence) :
    review check_e495f8387536_20 e = .complete ↔ fulfilled check_e495f8387536_20 e :=
  complete_iff check_e495f8387536_20 e
example : tests check_e495f8387536_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
