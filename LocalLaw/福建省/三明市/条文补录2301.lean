import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第十九条（节选）　市自然资源、应急管理主管部门应当会同住房和城乡建设、水行政、城市管理、交通运输等有关部门依法制定山体年度地质灾害防治方案和突发性地质灾害应急预案并组织实施。
并列行为核对
-/
def check_ff7e433215ed_19 : Rule := ⟨"市自然资源、应急管理主管部门", "会同住房和城乡建设、水行政、城市管理、交通运输等有关部门依法制定山体年度地质灾害防治方案和突发性地质灾害应急预案", .none, "组织实施"⟩
theorem rule_ff7e433215ed_19 (e : Evidence) :
    review check_ff7e433215ed_19 e = .met ↔ fulfilled check_ff7e433215ed_19 e :=
  met_iff check_ff7e433215ed_19 e
example : tests check_ff7e433215ed_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第十二条（节选）　因公共利益、自然环境变化等情况，需要调整水库水源保护区的，市人民政府应当对调整的必要性、可行性等进行充分论证，提出调整方案，报省人民政府批准并向社会公布。
并列公开核对
-/
def check_c728bf1fa98c_12 : Rule := ⟨"因公共利益、自然环境变化等情况，需要调整水库水源保护区的，市人民政府", "对调整的必要性、可行性等进行充分论证，提出调整方案，报省人民政府批准", .audience "向社会", "公布"⟩
theorem rule_c728bf1fa98c_12 (e : Evidence) :
    review check_c728bf1fa98c_12 e = .met ↔ fulfilled check_c728bf1fa98c_12 e :=
  met_iff check_c728bf1fa98c_12 e
example : tests check_c728bf1fa98c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第十四条（节选）　水库水源一级保护区的水质标准应当达到国家《地表水环境质量标准》中的Ⅱ类标准以上，并符合国家规定的《生活饮用水卫生标准》的要求。
并列行为核对
-/
def check_c728bf1fa98c_14 : Rule := ⟨"水库水源一级保护区的水质标准", "达到国家《地表水环境质量标准》中的Ⅱ类标准以上", .none, "符合国家规定的《生活饮用水卫生标准》的要求"⟩
theorem rule_c728bf1fa98c_14 (e : Evidence) :
    review check_c728bf1fa98c_14 e = .met ↔ fulfilled check_c728bf1fa98c_14 e :=
  met_iff check_c728bf1fa98c_14 e
example : tests check_c728bf1fa98c_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市东牙溪和薯沙溪水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a185786c693324
原文节选
第二十条（节选）　水库水源保护区域所在的县级人民政府应当在水库水源保护区域所在的乡（镇）、村（居）建设污水收集管网和污水集中处理设施，并保障和监督其正常运营；
并列行为核对
-/
def check_c728bf1fa98c_20 : Rule := ⟨"水库水源保护区域所在的县级人民政府", "在水库水源保护区域所在的乡（镇）、村（居）建设污水收集管网和污水集中处理设施", .none, "保障和监督其正常运营"⟩
theorem rule_c728bf1fa98c_20 (e : Evidence) :
    review check_c728bf1fa98c_20 e = .met ↔ fulfilled check_c728bf1fa98c_20 e :=
  met_iff check_c728bf1fa98c_20 e
example : tests check_c728bf1fa98c_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第二十一条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_098a6b3f1848_21 : Rule := ⟨"向市人民代表大会及其常务委员会提出法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_098a6b3f1848_21 (e : Evidence) :
    review check_098a6b3f1848_21 e = .met ↔ fulfilled check_098a6b3f1848_21 e :=
  met_iff check_098a6b3f1848_21 e
example : tests check_098a6b3f1848_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bcc2a83211b5
原文节选
第十九条（节选）　从事销售、诊疗、美容、寄养等犬只经营活动的，应当具备法律法规规定的条件，依法申领相关证照，并采取措施防止犬只扰民、维护环境卫生。
并列行为核对
-/
def check_09e3fa417a65_19 : Rule := ⟨"从事销售、诊疗、美容、寄养等犬只经营活动的，", "具备法律法规规定的条件，依法申领相关证照", .none, "采取措施防止犬只扰民、维护环境卫生"⟩
theorem rule_09e3fa417a65_19 (e : Evidence) :
    review check_09e3fa417a65_19 e = .met ↔ fulfilled check_09e3fa417a65_19 e :=
  met_iff check_09e3fa417a65_19 e
example : tests check_09e3fa417a65_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第四十一条（节选）　环境卫生作业服务单位对道路和公共场所的清扫、保洁应当遵守环境卫生作业规范，符合城市容貌标准和环境卫生质量标准，并按规定的时间作业，
并列行为核对
-/
def check_54cd20e80166_41 : Rule := ⟨"环境卫生作业服务单位对道路和公共场所的清扫、保洁", "遵守环境卫生作业规范，符合城市容貌标准和环境卫生质量标准", .none, "按规定的时间作业"⟩
theorem rule_54cd20e80166_41 (e : Evidence) :
    review check_54cd20e80166_41 e = .met ↔ fulfilled check_54cd20e80166_41 e :=
  met_iff check_54cd20e80166_41 e
example : tests check_54cd20e80166_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市泰宁历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a068ef637a4e
原文节选
第二十一条（节选）　历史城区内应当适度规划和配套建设满足居民生活需求的停车设施，并采取错时停车、社会停车资源共享、级差式计时停车收费等措施，
并列行为核对
-/
def check_f75aaeb10db0_21 : Rule := ⟨"历史城区内", "适度规划和配套建设满足居民生活需求的停车设施", .none, "采取错时停车、社会停车资源共享、级差式计时停车收费等措施"⟩
theorem rule_f75aaeb10db0_21 (e : Evidence) :
    review check_f75aaeb10db0_21 e = .met ↔ fulfilled check_f75aaeb10db0_21 e :=
  met_iff check_f75aaeb10db0_21 e
example : tests check_f75aaeb10db0_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《三明市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902594aeb23e09
原文节选
第十二条（节选）　市、县（市）人民政府应当根据自然地理条件、水文气象特征、建设项目特点等因素，制定海绵城市建设管控指标豁免清单，并向社会公布实施。
并列公开核对
-/
def check_53a1c2d03c6e_12 : Rule := ⟨"市、县（市）人民政府", "根据自然地理条件、水文气象特征、建设项目特点等因素，制定海绵城市建设管控指标豁免清单", .audience "向社会", "公布实施"⟩
theorem rule_53a1c2d03c6e_12 (e : Evidence) :
    review check_53a1c2d03c6e_12 e = .met ↔ fulfilled check_53a1c2d03c6e_12 e :=
  met_iff check_53a1c2d03c6e_12 e
example : tests check_53a1c2d03c6e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
