import Std

/- 《宁夏回族自治区实施《中华人民共和国红十字会法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2022-07-29，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff808181822581440182a093f2373565
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国红十字会法》办法»

/- 原文
第十六条　红十字会接受的捐赠款物，必须用于社会救助和公益事业。
红十字会发放捐赠款物时，应当尊重捐赠人的意愿，并向捐赠人通报捐赠款物的发放情况。对不适合救助对象需要的捐赠物资，征得捐赠人同意，并报上一级红十字会批准，可以依法变卖或者义卖，变卖、义卖所得款项仍用于原救助对象。
-/

/- 不适合救助对象需要的捐赠物资。依法变卖或者义卖前须征得捐赠人同意并经上一级红十字会批准，所得仍用于原救助对象。 -/
def maySellDonation (unsuitable donorConsents approved lawful : Bool) : Bool :=
  unsuitable && donorConsents && approved && lawful

theorem upperLevelApprovalIsNecessary (unsuitable consent lawful : Bool) :
    maySellDonation unsuitable consent false lawful = false := by
  cases unsuitable <;> cases consent <;> rfl

example : maySellDonation true true true true = true := by decide
example : maySellDonation true false true true = false := by decide

/- 原文
第十九条　县级以上红十字会应当建立健全对接受的捐赠款物的监督检查制度。
县级以上红十字会应当依法聘请独立第三方机构对捐赠款物的收入和使用情况进行审计，并将审计结果向社会公布。
县级以上红十字会应当建立健全信息公开制度，在统一的信息平台及时向社会公布捐赠款物的收入和使用情况，接受社会监督。涉及国家秘密、商业秘密、个人隐私以及捐赠人不同意公开信息的，不得公开。
-/

/- 县级以上红十字会捐赠款物收支公开例外。涉及国家秘密、商业秘密、个人隐私或者捐赠人不同意公开的信息不得公开。 -/
def donationDisclosureBarred
    (stateSecret tradeSecret personalPrivacy donorObjects : Bool) : Bool :=
  stateSecret || tradeSecret || personalPrivacy || donorObjects

theorem donorObjectionBarsDisclosure
    (stateSecret tradeSecret personalPrivacy : Bool) :
    donationDisclosureBarred stateSecret tradeSecret personalPrivacy true = true := by
  simp [donationDisclosureBarred]

example : donationDisclosureBarred false true false false = true := by decide
example : donationDisclosureBarred false false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国红十字会法》办法»
