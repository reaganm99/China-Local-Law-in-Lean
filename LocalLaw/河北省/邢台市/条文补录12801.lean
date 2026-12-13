import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第八条（节选）　邢台历史文化名城的保护对象包括：（一）以邢州古城“一道双城六坊”为代表的历史城区的传统格局和历史风貌；（二）以北大街、羊市道等为代表的历史文化街区，以皇寺镇、沙河城镇等为代表的历史文化名镇，以英谈村、王硇村等为代表的历史文化名村，以神头村、樊下曹村等为代表的传统村落，以马市街等为代表的历史文化风貌区；（三）以邢窑遗址、普利寺塔、京杭大运河（邢台段）、平乡文庙大成殿等为代表的文物保护单位，以古鲁东遗址、南黄泥村石造像等为代表的已登记不可移动文物；（四）以杨家巷19号民居、东大街102号民居等为代表的历史建筑，以布袋院或布袋院群落等为代表的传统风貌建筑；（五）以南宫129师东进纵队司令部旧址、抗大遗址群等为代表的近现代革命史迹；（六）以国家一级古树等为代表的古树名木；（七）以王其和太极拳、邢台梅花拳、广宗道教音乐等为代表的非物质文化遗产；（八）以邢襄、南关等为代表的地名文化遗产；（九）风景名胜、工业遗产、农业文化遗产、灌溉工程遗产等法律、法规规定的其他保护对象。
列举事项的分项归属
-/
def check_30d470be526d_8 : Rule :=
  ⟨"邢台历史文化名城的保护对象包括：", .candidate, ["以邢州古城“一道双城六坊”为代表的历史城区的传统格局和历史风貌", "以北大街、羊市道等为代表的历史文化街区，以皇寺镇、沙河城镇等为代表的历史文化名镇，以英谈村、王硇村等为代表的历史文化名村，以神头村、樊下曹村等为代表的传统村落，以马市街等为代表的历史文化风貌区", "以邢窑遗址、普利寺塔、京杭大运河（邢台段）、平乡文庙大成殿等为代表的文物保护单位，以古鲁东遗址、南黄泥村石造像等为代表的已登记不可移动文物", "以杨家巷19号民居、东大街102号民居等为代表的历史建筑，以布袋院或布袋院群落等为代表的传统风貌建筑", "以南宫129师东进纵队司令部旧址、抗大遗址群等为代表的近现代革命史迹", "以国家一级古树等为代表的古树名木", "以王其和太极拳、邢台梅花拳、广宗道教音乐等为代表的非物质文化遗产", "以邢襄、南关等为代表的地名文化遗产", "风景名胜、工业遗产、农业文化遗产、灌溉工程遗产等法律、法规规定的其他保护对象"]⟩
theorem rule_30d470be526d_8 (e : Evidence) :
    confirmed check_30d470be526d_8 e = true ↔ e.sameCase = true ∧ e.common check_30d470be526d_8.head = .yes ∧
      (∃ s ∈ check_30d470be526d_8.items, matched check_30d470be526d_8 e s = true) ∧
      (requiresAll check_30d470be526d_8.mode = true → ∀ s ∈ check_30d470be526d_8.items, accounted check_30d470be526d_8 e s = true) :=
  confirmed_iff check_30d470be526d_8 e
set_option maxRecDepth 4096 in
example : tests check_30d470be526d_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十七条（节选）　重点治理下列影响网络电信文明的行为：(一)编造、发布或者传播虚假不实、低级庸俗、封建迷信等不良信息；(二)擅自泄露他人隐私；(三)拨打骚扰电话，发送骚扰短信；(四)以发帖、跟帖、转发、评论、智能换脸、智能变声等方式侮辱、诽谤他人。
列举事项的分项归属
-/
def check_21bfd8a7fbb4_17 : Rule :=
  ⟨"重点治理下列影响网络电信文明的行为：", .candidate, ["编造、发布或者传播虚假不实、低级庸俗、封建迷信等不良信息", "擅自泄露他人隐私", "拨打骚扰电话，发送骚扰短信", "以发帖、跟帖、转发、评论、智能换脸、智能变声等方式侮辱、诽谤他人"]⟩
theorem rule_21bfd8a7fbb4_17 (e : Evidence) :
    confirmed check_21bfd8a7fbb4_17 e = true ↔ e.sameCase = true ∧ e.common check_21bfd8a7fbb4_17.head = .yes ∧
      (∃ s ∈ check_21bfd8a7fbb4_17.items, matched check_21bfd8a7fbb4_17 e s = true) ∧
      (requiresAll check_21bfd8a7fbb4_17.mode = true → ∀ s ∈ check_21bfd8a7fbb4_17.items, accounted check_21bfd8a7fbb4_17 e s = true) :=
  confirmed_iff check_21bfd8a7fbb4_17 e
set_option maxRecDepth 4096 in
example : tests check_21bfd8a7fbb4_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二十四条（节选）　市、县级人民政府水行政主管部门及其行政执法人员依法履行河道采砂监督检查职责，有权采取下列措施：（一）进入采砂单位或个人的生产、经营场所进行调查；（二）要求采砂单位或个人如实提供与河道采砂有关的资料；（三）责令采砂单位或个人停止违法采砂行为；（四）责令采砂单位或个人停止违法售砂行为。
列举事项的分项归属
-/
def check_f451e0e16617_24 : Rule :=
  ⟨"市、县级人民政府水行政主管部门及其行政执法人员依法履行河道采砂监督检查职责，有权采取下列措施：", .candidate, ["进入采砂单位或个人的生产、经营场所进行调查", "要求采砂单位或个人如实提供与河道采砂有关的资料", "责令采砂单位或个人停止违法采砂行为", "责令采砂单位或个人停止违法售砂行为"]⟩
theorem rule_f451e0e16617_24 (e : Evidence) :
    confirmed check_f451e0e16617_24 e = true ↔ e.sameCase = true ∧ e.common check_f451e0e16617_24.head = .yes ∧
      (∃ s ∈ check_f451e0e16617_24.items, matched check_f451e0e16617_24 e s = true) ∧
      (requiresAll check_f451e0e16617_24.mode = true → ∀ s ∈ check_f451e0e16617_24.items, accounted check_f451e0e16617_24 e s = true) :=
  confirmed_iff check_f451e0e16617_24 e
set_option maxRecDepth 4096 in
example : tests check_f451e0e16617_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第十一条（节选）　本条例第十条规定范围以外的下列邢窑文化资源，可以经申请列入保护名录：（一）邢窑特色制瓷工艺和流程；（二）能够反映邢窑陶瓷传统制作技艺且保存相对完好的窑炉、作坊和矿址等；（三）具有邢窑文化价值的重要实物、文献、手稿、图书资料、影像资料等；（四）具有邢窑文化价值的邢窑传统制作技艺项目及能够熟练掌握、运用和传承相关技艺的技艺代表人；（五）具有邢窑文化价值的民间文学、艺术和民俗等；（六）其他需要保护的邢窑文化资源。
列举事项的分项归属
-/
def check_fe77a4f81f68_11 : Rule :=
  ⟨"本条例第十条规定范围以外的下列邢窑文化资源，可以经申请列入保护名录：", .candidate, ["邢窑特色制瓷工艺和流程", "能够反映邢窑陶瓷传统制作技艺且保存相对完好的窑炉、作坊和矿址等", "具有邢窑文化价值的重要实物、文献、手稿、图书资料、影像资料等", "具有邢窑文化价值的邢窑传统制作技艺项目及能够熟练掌握、运用和传承相关技艺的技艺代表人", "具有邢窑文化价值的民间文学、艺术和民俗等", "其他需要保护的邢窑文化资源"]⟩
theorem rule_fe77a4f81f68_11 (e : Evidence) :
    confirmed check_fe77a4f81f68_11 e = true ↔ e.sameCase = true ∧ e.common check_fe77a4f81f68_11.head = .yes ∧
      (∃ s ∈ check_fe77a4f81f68_11.items, matched check_fe77a4f81f68_11 e s = true) ∧
      (requiresAll check_fe77a4f81f68_11.mode = true → ∀ s ∈ check_fe77a4f81f68_11.items, accounted check_fe77a4f81f68_11 e s = true) :=
  confirmed_iff check_fe77a4f81f68_11 e
set_option maxRecDepth 4096 in
example : tests check_fe77a4f81f68_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
