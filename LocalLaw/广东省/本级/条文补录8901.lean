import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十九条（节选）　高等院校、科学技术研究开发机构等单位担任行政职务的人员在科技成果转化活动中，滥用职权、徇私舞弊、非法牟利、骗取奖励或者报酬的，由主管部门责令改正，
责令改正事项核对
-/
def check_2f3252d08cc9_49 : Rule :=
  ⟨"高等院校、科学技术研究开发机构等单位担任行政职务的人员在科技成果转化活动中，滥用职权、徇私舞弊、非法牟利、骗取奖励或者报酬的", "主管部门", "改正", .unspecified⟩
theorem rule_2f3252d08cc9_49 (e : Evidence) :
    review check_2f3252d08cc9_49 e = .matched ↔ confirmed check_2f3252d08cc9_49 e :=
  matched_iff check_2f3252d08cc9_49 e
example : tests check_2f3252d08cc9_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第八十三条（节选）　违反本条例第四十五条和第五十二条规定，建设工程未经验线，或者验线不合格擅自开工的，由城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府责令停止建设，
责令停止事项核对
-/
def check_af315c3996bd_83 : Rule :=
  ⟨"违反本条例第四十五条和第五十二条规定，建设工程未经验线，或者验线不合格擅自开工的", "城市、县人民政府城乡规划主管部门或者省人民政府指定的镇人民政府", "停止建设", .unspecified⟩
theorem rule_af315c3996bd_83 (e : Evidence) :
    review check_af315c3996bd_83 e = .matched ↔ confirmed check_af315c3996bd_83 e :=
  matched_iff check_af315c3996bd_83 e
example : tests check_af315c3996bd_83 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十六条（节选）　生产经营单位未依法设置安全生产管理机构或者配备安全生产管理人员、进行安全生产考核和培训、为从业人员提供劳动防护用品的，由具体实施安全生产监督管理的部门责令限期改正；
责令限期改正事项核对
-/
def check_030df7071791_46 : Rule :=
  ⟨"生产经营单位未依法设置安全生产管理机构或者配备安全生产管理人员、进行安全生产考核和培训、为从业人员提供劳动防护用品的", "具体实施安全生产监督管理的部门", "改正", .deadline⟩
theorem rule_030df7071791_46 (e : Evidence) :
    review check_030df7071791_46 e = .matched ↔ confirmed check_030df7071791_46 e :=
  matched_iff check_030df7071791_46 e
example : tests check_030df7071791_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第三十二条（节选）　从事加工修理业的经营者违反本办法第十五条第二款规定的，由市场监督管理、交通、工业和信息化等部门按照各自职责责令改正；
责令改正事项核对
-/
def check_4b7ae1f89117_32 : Rule :=
  ⟨"从事加工修理业的经营者违反本办法第十五条第二款规定的", "市场监督管理、交通、工业和信息化等部门按照各自职责", "改正", .unspecified⟩
theorem rule_4b7ae1f89117_32 (e : Evidence) :
    review check_4b7ae1f89117_32 e = .matched ↔ confirmed check_4b7ae1f89117_32 e :=
  matched_iff check_4b7ae1f89117_32 e
example : tests check_4b7ae1f89117_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省岭南中药材保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194831aca724fcd
原文节选
第六十条（节选）　违反本条例第三十二条规定，未按照保护种类种植技术规程进行生产的，由县级以上人民政府农业农村或者林业主管部门责令改正；
责令改正事项核对
-/
def check_9a527fc6e3f4_60 : Rule :=
  ⟨"违反本条例第三十二条规定，未按照保护种类种植技术规程进行生产的", "县级以上人民政府农业农村或者林业主管部门", "改正", .unspecified⟩
theorem rule_9a527fc6e3f4_60 (e : Evidence) :
    review check_9a527fc6e3f4_60 e = .matched ↔ confirmed check_9a527fc6e3f4_60 e :=
  matched_iff check_9a527fc6e3f4_60 e
example : tests check_9a527fc6e3f4_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175642168d42f92
原文节选
第六十条（节选）　违反本条例第二十八条规定，开发利用旅游资源未采取保护措施，造成生态环境或者人文资源破坏的，由旅游主管部门或者其他有关部门责令停止违法行为，
责令停止事项核对
-/
def check_42272f657f0e_60 : Rule :=
  ⟨"违反本条例第二十八条规定，开发利用旅游资源未采取保护措施，造成生态环境或者人文资源破坏的", "旅游主管部门或者其他有关部门", "停止违法行为", .unspecified⟩
theorem rule_42272f657f0e_60 (e : Evidence) :
    review check_42272f657f0e_60 e = .matched ↔ confirmed check_42272f657f0e_60 e :=
  matched_iff check_42272f657f0e_60 e
example : tests check_42272f657f0e_60 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十五条（节选）　违反本条例第十七条规定，擅自发布地方标准的，由同级标准化行政主管部门责令限期改正；
责令限期改正事项核对
-/
def check_847b7b9ab5dc_45 : Rule :=
  ⟨"违反本条例第十七条规定，擅自发布地方标准的", "同级标准化行政主管部门", "改正", .deadline⟩
theorem rule_847b7b9ab5dc_45 (e : Evidence) :
    review check_847b7b9ab5dc_45 e = .matched ↔ confirmed check_847b7b9ab5dc_45 e :=
  matched_iff check_847b7b9ab5dc_45 e
example : tests check_847b7b9ab5dc_45 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《广东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f8acdd9f6682
原文节选
第七十一条（节选）　各级人民政府、各级爱卫会及其成员单位，违反本条例规定未依法履行职责的，由其上级机关责令改正；
责令改正事项核对
-/
def check_27e71cb82a11_71 : Rule :=
  ⟨"各级人民政府、各级爱卫会及其成员单位，违反本条例规定未依法履行职责的", "其上级机关", "改正", .unspecified⟩
theorem rule_27e71cb82a11_71 (e : Evidence) :
    review check_27e71cb82a11_71 e = .matched ↔ confirmed check_27e71cb82a11_71 e :=
  matched_iff check_27e71cb82a11_71 e
example : tests check_27e71cb82a11_71 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179eff8924577fd
原文节选
第五十七条（节选）　违反本条例规定，擅自变更利用财政性资金建设的科普场馆功能的，由相关主管部门责令改正；
责令改正事项核对
-/
def check_f0bfc5e30677_57 : Rule :=
  ⟨"违反本条例规定，擅自变更利用财政性资金建设的科普场馆功能的", "相关主管部门", "改正", .unspecified⟩
theorem rule_f0bfc5e30677_57 (e : Evidence) :
    review check_f0bfc5e30677_57 e = .matched ↔ confirmed check_f0bfc5e30677_57 e :=
  matched_iff check_f0bfc5e30677_57 e
example : tests check_f0bfc5e30677_57 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第五十六条（节选）　各级人民政府，教育、人力资源和社会保障以及其他行政部门违反本条例规定未依法履行职责的，由其上级机关责令改正；
责令改正事项核对
-/
def check_dcad5e46f835_56 : Rule :=
  ⟨"各级人民政府，教育、人力资源和社会保障以及其他行政部门违反本条例规定未依法履行职责的", "其上级机关", "改正", .unspecified⟩
theorem rule_dcad5e46f835_56 (e : Evidence) :
    review check_dcad5e46f835_56 e = .matched ↔ confirmed check_dcad5e46f835_56 e :=
  matched_iff check_dcad5e46f835_56 e
example : tests check_dcad5e46f835_56 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
