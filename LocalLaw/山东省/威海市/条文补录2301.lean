import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第五十五条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_8dabf71afec6_55 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_8dabf71afec6_55 (e : Evidence) :
    review check_8dabf71afec6_55 e = .met ↔ fulfilled check_8dabf71afec6_55 e :=
  met_iff check_8dabf71afec6_55 e
example : tests check_8dabf71afec6_55 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第十四条（节选）　城乡供水工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并遵守国家有关技术标准和规范。
并列行为核对
-/
def check_0aad0ee87cbc_14 : Rule := ⟨"城乡供水工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "遵守国家有关技术标准和规范"⟩
theorem rule_0aad0ee87cbc_14 (e : Evidence) :
    review check_0aad0ee87cbc_14 e = .met ↔ fulfilled check_0aad0ee87cbc_14 e :=
  met_iff check_0aad0ee87cbc_14 e
example : tests check_0aad0ee87cbc_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第三十三条（节选）　在发生可能影响城乡供水水质的突发事件时，城乡供水单位应当采取应急处理措施，向所在地市、区（县级市）人民政府报告，并向社会公开。
并列公开核对
-/
def check_0aad0ee87cbc_33 : Rule := ⟨"在发生可能影响城乡供水水质的突发事件时，城乡供水单位", "采取应急处理措施，向所在地市、区（县级市）人民政府报告", .audience "向社会", "公开"⟩
theorem rule_0aad0ee87cbc_33 (e : Evidence) :
    review check_0aad0ee87cbc_33 e = .met ↔ fulfilled check_0aad0ee87cbc_33 e :=
  met_iff check_0aad0ee87cbc_33 e
example : tests check_0aad0ee87cbc_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第十六条（节选）　养老服务设施因公共利益需要依法拆迁的，市、区（县级市）人民政府应当按照不低于原有服务标准、生活环境等原则，就近妥善做好老年人迁移安置，并做好老年人的解释和安抚工作。
并列行为核对
-/
def check_f9d788f9021c_16 : Rule := ⟨"养老服务设施因公共利益需要依法拆迁的，市、区（县级市）人民政府", "按照不低于原有服务标准、生活环境等原则，就近妥善做好老年人迁移安置", .none, "做好老年人的解释和安抚工作"⟩
theorem rule_f9d788f9021c_16 (e : Evidence) :
    review check_f9d788f9021c_16 e = .met ↔ fulfilled check_f9d788f9021c_16 e :=
  met_iff check_f9d788f9021c_16 e
example : tests check_f9d788f9021c_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
原文节选
第二十七条（节选）　山体修复治理工程竣工后，负有山体修复治理责任的单位和个人应当会同山体保护责任主体，依照法律法规和山体修复治理方案组织竣工验收，并将验收合格的有关资料报自然资源等行政主管部门备案。
并列行为核对
-/
def check_59c3e7be575d_27 : Rule := ⟨"山体修复治理工程竣工后，负有山体修复治理责任的单位和个人", "会同山体保护责任主体，依照法律法规和山体修复治理方案组织竣工验收", .none, "将验收合格的有关资料报自然资源等行政主管部门备案"⟩
theorem rule_59c3e7be575d_27 (e : Evidence) :
    review check_59c3e7be575d_27 e = .met ↔ fulfilled check_59c3e7be575d_27 e :=
  met_iff check_59c3e7be575d_27 e
example : tests check_59c3e7be575d_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第八条（节选）　市、区（县级市）人民政府有关部门应当建立不文明行为举报、投诉、查处制度，公布举报投诉电话、邮箱等，受理举报、投诉，并对违法的不文明行为予以查处。
并列行为核对
-/
def check_7605d4e0e6dc_8 : Rule := ⟨"市、区（县级市）人民政府有关部门", "建立不文明行为举报、投诉、查处制度，公布举报投诉电话、邮箱等，受理举报、投诉", .none, "对违法的不文明行为予以查处"⟩
theorem rule_7605d4e0e6dc_8 (e : Evidence) :
    review check_7605d4e0e6dc_8 e = .met ↔ fulfilled check_7605d4e0e6dc_8 e :=
  met_iff check_7605d4e0e6dc_8 e
example : tests check_7605d4e0e6dc_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第十九条（节选）　对家庭成员中的残疾人应当履行扶养义务，并鼓励和帮助残疾人增强自强自立能力。
并列行为核对
-/
def check_7605d4e0e6dc_19 : Rule := ⟨"对家庭成员中的残疾人", "履行扶养义务", .none, "鼓励和帮助残疾人增强自强自立能力"⟩
theorem rule_7605d4e0e6dc_19 (e : Evidence) :
    review check_7605d4e0e6dc_19 e = .met ↔ fulfilled check_7605d4e0e6dc_19 e :=
  met_iff check_7605d4e0e6dc_19 e
example : tests check_7605d4e0e6dc_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
原文节选
第十五条（节选）　厨余垃圾收集、运输单位应当按照相关作业标准、规范和收集、运输协议，及时收集、运输厨余垃圾，并交由具备相应资质条件的厨余垃圾处理单位进行处理。
并列行为核对
-/
def check_4bcd00716b3e_15 : Rule := ⟨"厨余垃圾收集、运输单位", "按照相关作业标准、规范和收集、运输协议，及时收集、运输厨余垃圾", .none, "交由具备相应资质条件的厨余垃圾处理单位进行处理"⟩
theorem rule_4bcd00716b3e_15 (e : Evidence) :
    review check_4bcd00716b3e_15 e = .met ↔ fulfilled check_4bcd00716b3e_15 e :=
  met_iff check_4bcd00716b3e_15 e
example : tests check_4bcd00716b3e_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十一条（节选）　绿道应当合理配套建设服务驿站，并保持开放状态。
并列行为核对
-/
def check_a351da003a05_11 : Rule := ⟨"绿道", "合理配套建设服务驿站", .none, "保持开放状态"⟩
theorem rule_a351da003a05_11 (e : Evidence) :
    review check_a351da003a05_11 e = .met ↔ fulfilled check_a351da003a05_11 e :=
  met_iff check_a351da003a05_11 e
example : tests check_a351da003a05_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十条（节选）　市、区（县级市）人民政府应当根据本行政区域内经济社会发展需要和水资源开发利用现状，按照优先保障居民生活饮用水的原则，统筹规划确定饮用水水源地并向社会公布。
并列公开核对
-/
def check_ccbaa8488601_10 : Rule := ⟨"市、区（县级市）人民政府", "根据本行政区域内经济社会发展需要和水资源开发利用现状，按照优先保障居民生活饮用水的原则，统筹规划确定饮用水水源地", .audience "向社会", "公布"⟩
theorem rule_ccbaa8488601_10 (e : Evidence) :
    review check_ccbaa8488601_10 e = .met ↔ fulfilled check_ccbaa8488601_10 e :=
  met_iff check_ccbaa8488601_10 e
example : tests check_ccbaa8488601_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十八条（节选）　市、区（县级市）人民政府应当组织生态环境等部门，对饮用水水源保护区和供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素，并采取相应的风险防范措施。
并列行为核对
-/
def check_ccbaa8488601_28 : Rule := ⟨"市、区（县级市）人民政府", "组织生态环境等部门，对饮用水水源保护区和供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素", .none, "采取相应的风险防范措施"⟩
theorem rule_ccbaa8488601_28 (e : Evidence) :
    review check_ccbaa8488601_28 e = .met ↔ fulfilled check_ccbaa8488601_28 e :=
  met_iff check_ccbaa8488601_28 e
example : tests check_ccbaa8488601_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
